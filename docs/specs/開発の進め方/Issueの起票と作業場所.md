# Issueの起票と作業場所

## 変更の目的を Issue に記録する

```yaml
id: E-029
kind: task
domain: development
decision: proposed
```

開発者は変更の目的と対象を Issue に記述する。

メモから始める場合は元の疑問を参照できるようにする。複数の仕様を変更する場合は一つの Issue に対象 ID を列挙する。

## プロジェクト内の Issue

```yaml
id: E-046
kind: data
domain: development
decision: proposed
```

[文書ディレクトリ](../仕様の基本/プロジェクト設定と仕様の読み込み.md#ディレクトリの設定)内で、Issue ごとに一つの Markdown ファイルを作って管理する。新規ファイルは[命名規約](../../authoring.md#ファイルの命名規約)に従い、起票時の UTC 日付と短い名前を付ける。YAML に Issue ID、種類、進行状態、対象の仕様 ID 一覧（`targets`）を記述する。本文には背景と提案の比較を残す。提案ごとの採否と理由は、同じ Issue の [`decisions`](../../authoring.md#提案ごとの判断を残す) に記録する。判断をまだ記録していない Issue も扱える。

仕様側からは `targets` を逆引きする。GitLab・GitHub の Issue 連携は当面の対象外とする。

[自己適用の保管規約](../../lifecycle.md#保管と再開の手順)では起票先を `issues/`、完了後の保管先を `archive/issues/<保管時のUTC年>/` とする。移動待ちの完了分は起票先に置ける。同じ ID の Issue はどちらか一方にだけ置き、保管や再開で ID を発行し直さない。

## 選択した仕様から Issue を起票する

```yaml
id: E-031
kind: function
domain: development
decision: proposed
```

選択した仕様から Issue を起票すると、後から Issue と対象の仕様を双方向に辿れる。

選択中の要素 ID は起票案の対象に含まれる。開発者が背景と対象を確認してからプロジェクト内に保存する。

### 関連

**実現する業務タスク**

- [変更の目的を Issue に記録する](#変更の目的を-issue-に記録する "realizes:E-029")

**読み取るデータ**

- [仕様要素](../仕様の基本/業務とシステムの対応.md#仕様要素 "reads:E-002")

**生成するデータ**

- [プロジェクト内の Issue](#プロジェクト内の-issue "produces:E-046")

**適用する規約**

- [Issue の終了と仕様の採用](仕様のレビューと採否.md#issue-の終了と仕様の採用 "applies:E-047")

## Issue の作業場所を用意する

```yaml
id: E-030
kind: task
domain: development
decision: proposed
```

既存の作業ツリーを使うか、並行作業のために Git worktree を追加する。どちらの場合も、そこで扱う Issue を確認する。

設計セッションの開始時に、対象の作業場所を識別できるようにする。

作業場所を用意するときはプロジェクトの開発規約を読み、対象の Issue、作業目的、ブランチの役割、作業開始時のコミットを照合する。

### 未確定事項

並行作業で追加の worktree が必要になったとき、誰が作成を指示するか。

### 関連

**読み取るデータ**

- [プロジェクト情報](../仕様の基本/プロジェクト設定と仕様の読み込み.md#プロジェクト情報 "reads:E-061")

## 並行作業中に対象の Issue と作業場所を識別できる

```yaml
id: E-060
kind: criterion
domain: development
decision: proposed
```

二つの Issue に別々の worktree を用意した状態で、一方の設計セッションを開始する。仕様を編集する前に、開発者とエージェントが同じ Issue ID と作業場所を特定できる。

同じ Issue に設計用と実装用の作業場所がある場合も、開発規約から各ブランチの役割を特定できる。実装用の名前が付いていても、レビュー記録がなければ採用範囲は未確認と表示される。

### 関連

**確認する対象**

- [Issue の作業場所を用意する](#issue-の作業場所を用意する "specifies:E-030")
- [設計セッションを開始する](設計相談と仕様変更案.md#設計セッションを開始する "specifies:E-037")
- [プロジェクト内の Issue](#プロジェクト内の-issue "specifies:E-046")
- [プロジェクト情報](../仕様の基本/プロジェクト設定と仕様の読み込み.md#プロジェクト情報 "specifies:E-061")
