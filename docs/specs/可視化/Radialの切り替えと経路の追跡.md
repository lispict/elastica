# Radialの切り替えと経路の追跡

## 表示形式と区画と強調の独立性

```yaml
id: E-025
kind: rule
domain: visualization
decision: proposed
```

表示形式、区画の基準、強調の条件は独立して選べる。区画を変えても要素 ID と意味的関係は維持される。

例えば、失敗したテストの強調を保ったまま統合表示から分割表示に切り替えられる。同じ区画で絞り込むと、残った要素の位置は維持される。

## 統合表示と分割表示の連続的な切り替え

```yaml
id: E-026
kind: function
domain: visualization
decision: proposed
```

統合と分割を滑らかに切り替え、移動中の要素に接続線の両端が追従する。

一つの円が複数の円に分かれ、逆の操作で再び集まる。切り替えの間も、選択した要素は同じ ID で追跡される。

### 関連

**読み取るデータ**

- [仕様要素](../仕様の基本/業務とシステムの対応.md#仕様要素 "reads:E-002")
- [意味的関係](../仕様の基本/業務とシステムの対応.md#意味的関係 "reads:E-005")

**適用する規約**

- [表示形式と区画と強調の独立性](#表示形式と区画と強調の独立性 "applies:E-025")

## 線の束ね方と影響経路の区別

```yaml
id: E-027
kind: rule
domain: visualization
decision: proposed
```

線を束ねた場合も、個別の関係の向き、関係名、相手の ID を確認できる。描画上の中継点は影響経路に含めない。

Hierarchical Edge Bundling には表示中の階層を使う。仕様上の経路には型付きの関係だけを使う。

## 表示を切り替えても調査を継続できる

```yaml
id: E-028
kind: criterion
domain: visualization
decision: proposed
```

統合表示でルールを選び、分割表示で機能とテストを確認し、関連する Issue に表示を絞ってから元の表示に戻る。選び直さずに CLI と同じ影響経路を確認できる。

戻ると元の選択が復元され、切り替え前と同じ要素と関係を確認できる。

### 関連

**確認する対象**

- [Unified Radial による全体表示](Radialの表示形式.md#unified-radial-による全体表示 "specifies:E-022")
- [Split Radial による領域間の比較](Radialの表示形式.md#split-radial-による領域間の比較 "specifies:E-023")
- [Focus Radial による対象の絞り込み](Radialの表示形式.md#focus-radial-による対象の絞り込み "specifies:E-024")
- [表示形式と区画と強調の独立性](#表示形式と区画と強調の独立性 "specifies:E-025")
- [統合表示と分割表示の連続的な切り替え](#統合表示と分割表示の連続的な切り替え "specifies:E-026")
- [線の束ね方と影響経路の区別](#線の束ね方と影響経路の区別 "specifies:E-027")
- [変更影響の探索](../検証/変更の影響範囲.md#変更影響の探索 "specifies:E-019")
