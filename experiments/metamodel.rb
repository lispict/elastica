# 自己記述の読取実験。リポジトリのファイルは更新しない。
require 'yaml'

ROOT = File.expand_path('..', __dir__)

def load_yaml(text)
  tree = Psych.parse_stream(text)
  raise 'expected one document' unless tree.children.size == 1
  tree.each do |node|
    next unless node.mapping?
    keys = node.children.each_slice(2).map { |key, _| key.value }
    raise 'duplicate key' unless keys == keys.uniq
  end
  YAML.safe_load(text)
end

def names(values)
  raise 'invalid vocabulary' unless values.is_a?(Array) && !values.empty? &&
    values.all? { |v| v.is_a?(String) && !v.strip.empty? } && values == values.uniq
  values
end

def index(rows)
  raise 'invalid rows' unless rows.is_a?(Array) && rows.all? { |r| r.is_a?(Hash) }
  names(rows.map { |r| r['name'] }).zip(rows).to_h
end

class Model
  def initialize(model, domains)
    raise 'invalid sections' unless model.keys.sort == %w[decisions kinds records relations]
    @records = index(model['records'])
    @fields = @records.transform_values { |r| index(r['fields']) }
    raise 'reserved type' unless (@records.keys & %w[text boolean]).empty?
    # 定義を使う前に、読取器自身が必要とするキーとフラグだけを保証する。
    %w[record field kind relation element edge].each { |name| @fields.fetch(name) }
    @records.each_value do |record|
      record['fields'].each do |field|
        %w[many optional].each { |key| check('boolean', field[key]) if field.key?(key) }
        type = field.fetch('type')
        raise "unknown type #{type}" unless @records.key?(type) || %w[text boolean].include?(type)
      end
    end
    @records.each_value { |record| check('record', record) }
    @kinds = index(model['kinds'])
    @relations = index(model['relations'])
    @kinds.each_value { |kind| check('kind', kind) }
    @relations.each_value do |relation|
      check('relation', relation)
      %w[source target].each do |side|
        raise 'unknown endpoint' unless (names(relation[side]) - @kinds.keys).empty?
      end
    end
    @domains = names(domains)
    @decisions = names(model['decisions'])
  end

  # 型の参照を先に展開せず、入力値の子だけを再帰的に検査する。
  def check(type, value)
    case type
    when 'text'
      raise 'expected text' unless value.is_a?(String) && !value.strip.empty?
    when 'boolean'
      raise 'expected boolean' unless [true, false].include?(value)
    else
      fields = @fields.fetch(type)
      raise "invalid #{type}" unless value.is_a?(Hash) && (value.keys - fields.keys).empty?
      fields.each do |name, field|
        next if !value.key?(name) && field['optional']
        raise "missing #{type}.#{name}" unless value.key?(name)
        items = field['many'] ? value[name] : [value[name]]
        raise "expected list #{name}" unless items.is_a?(Array)
        items.each { |item| check(field['type'], item) }
      end
    end
  end

  def inspect_graph(rows)
    nodes = {}
    rows.each do |row|
      check('element', row)
      id = row.fetch('id')
      raise "duplicate #{id}" if nodes.key?(id)
      raise "unknown kind #{id}" unless @kinds.key?(row['kind'])
      raise "unknown domain #{id}" unless @domains.include?(row['domain'])
      raise "unknown decision #{id}" unless @decisions.include?(row['decision'])
      nodes[id] = row
    end
    edges = []
    errors = []
    nodes.each do |id, row|
      row.fetch('relationships', []).each do |edge|
        type, target = edge.values_at('type', 'target')
        triple = [id, type, target]
        edges << triple
        rule = @relations[type]
        if !rule
          errors << ['UNKNOWN_RELATION', *triple]
        elsif !nodes.key?(target)
          errors << ['UNKNOWN_REFERENCE', *triple]
        elsif !rule['source'].include?(row['kind']) || !rule['target'].include?(nodes[target]['kind'])
          errors << ['WRONG_ENDPOINT_KIND', *triple]
        end
      end
    end
    warn 'DUPLICATE_RELATION' if edges != edges.uniq
    [edges.uniq, errors]
  end
end

def expect_failure(message)
  yield
  raise "expected failure: #{message}"
rescue RuntimeError => e
  raise unless e.message == message
end

def schema_copy
  load_yaml(File.read(File.join(ROOT, 'metamodel/model.yaml')))
end

schema = schema_copy
domains = load_yaml(File.read(File.join(ROOT, 'metamodel/domains.yaml')))
model = Model.new(schema, domains)
rows = Dir[File.join(ROOT, 'specs/*/*.md')].sort.map do |path|
  prefix, front, body = File.read(path).split(/^---\r?$/, 3)
  raise path unless prefix == '' && body && body.strip.match?(/\A# [^\n]+\n\s*\S/)
  load_yaml(front)
end
raise 'no specs' if rows.empty?
edges, errors = model.inspect_graph(rows)
abort errors.inspect unless errors.empty?
puts "#{rows.size} elements, #{edges.size} relations"
edges.group_by { |_, type, _| type }.sort.each { |type, group| puts "#{type}: #{group.size}" }

# ISSUE-001 の条件を、二つの実例だけで再現する。
sample = %w[E-041 E-040 E-014 E-005].map do |id|
  rows.find { |r| r['id'] == id }.merge('relationships' => [])
end
sample[0]['relationships'] << {'type'=>'reads', 'target'=>'E-040'}
sample[2]['relationships'] << {'type'=>'reads', 'target'=>'E-005'}
raise 'current reads' unless model.inspect_graph(sample).last.empty?
previous = schema_copy
previous['relations'].find { |r| r['name'] == 'reads' }['source'].delete('task')
expected = [%w[WRONG_ENDPOINT_KIND E-041 reads E-040]]
old_model = Model.new(previous, domains)
raise 'previous reads' unless old_model.inspect_graph(sample).last == expected
affected = old_model.inspect_graph(rows).last
expected_sources = edges.select { |_, type, _| type == 'reads' }.select do |id, _, _|
  rows.any? { |row| row['id'] == id && row['kind'] == 'task' }
end
raise 'unexpected impact' unless affected == expected_sources.map { |edge| ['WRONG_ENDPOINT_KIND', *edge] }
puts "Without task reads: #{affected.size} affected"
affected.each { |error| puts error.join(' ') }
sample[0]['relationships'][0]['type'] = 'verifies'
raise 'external' unless model.inspect_graph(sample).last == [%w[UNKNOWN_RELATION E-041 verifies E-040]]
sample[0]['relationships'][0]['type'] = 'reads'
sample[0]['relationships'][0]['target'] = 'E-014'
raise 'wrong target' unless model.inspect_graph(sample).last == [%w[WRONG_ENDPOINT_KIND E-041 reads E-014]]
sample[0]['relationships'][0]['target'] = 'missing'
raise 'reference' unless model.inspect_graph(sample).last == [%w[UNKNOWN_REFERENCE E-041 reads missing]]
expect_failure('missing element.domain') { model.check('element', rows.first.reject { |k,_| k == 'domain' }) }
expect_failure('duplicate E-041') { model.inspect_graph(sample + [sample.first]) }
expect_failure('duplicate key') { load_yaml("id: a\nid: b\n") }
broken = schema_copy
broken['relations'].first['source'] = ['missing']
expect_failure('unknown endpoint') { Model.new(broken, domains) }
broken = schema_copy
broken['records'].first['fields'].first['unexpected'] = true
expect_failure('invalid field') { Model.new(broken, domains) }
broken = schema_copy
broken['records'].first['fields'].first['many'] = 'true'
expect_failure('expected boolean') { Model.new(broken, domains) }
puts 'Bootstrap and ISSUE-001 checks passed'
