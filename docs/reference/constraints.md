# 仕様モデルの制約と診断の設計案

最初の自己適用では、参照を一つ壊したときに、開発者が直すべき箇所を特定できることを目指す。そのために、仕様を読み込める条件、違反時の振る舞い、検証器そのものを確かめる方法を定める。

## 何を判定するか

| 判定 | 問い | 参照整合性の例 |
| --- | --- | --- |
| モデルの検査 | 入力を一意に解釈し、定義された関係を辿れるか | 機能 [E-014](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-014.md) が適用する [E-013](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-013.md) は実在するルールか |
| 仕様のテスト | 指定した入力に対する実測値が、合意した期待を満たすか | 存在しない ID を与えたとき、CLI が失敗し、正しい参照元を示すか（[E-016](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-016.md)） |
| 人によるレビュー | その期待は業務上の目的に合っているか | 表示された情報だけで開発者が修正できるか |

壊れた入力を正しく拒否できた場合、**入力の検査は失敗し、検証器のテストは成功する。** 二つの結果にそれぞれ対象と版を記録する。

[仕様棚卸し](spec-inventory.md) の仕様要素 E-013 は、elastica が守るべきルールを述べている。この文書では、検証器がそのルールをどう判定するかを制約として提案する。初期段階では、判定条件をレビューし、独立した期待値をテストに固定する。自然言語のルールを追加しただけで、機械判定の対象には含めない。

## 初期の検査項目

診断コードには仮の名前を使う。仕様を記述した箇所を診断の対象とする。ID、所属、参照などに複数の不備があっても、前提が揃った検査は続行される。

| 診断コード | 判定条件 | 扱い |
| --- | --- | --- |
| `MISSING_FIELD` | 要素の ID、名前、種別、説明、または関係の必須項目が欠けている | エラー |
| `INVALID_VALUE` | 値の型が違う、または必須の文字列が空白だけで構成されている | エラー |
| `UNKNOWN_KIND` | 要素の種別が[定義した種類](element-types.md)にない | エラー |
| `DUPLICATE_ID` | [共通の論理 ID 空間](identity.md)で、異なる対象に同じ ID が定義されている | エラー |
| `INVALID_MEMBERSHIP` | [主所属](containment.md)が欠けている、値が入っていない、または複数ある | エラー |
| `UNKNOWN_DOMAIN` | 主所属が未定義のドメインを指す | エラー |
| `UNKNOWN_RELATION` | [関係型](relationships.md)が定義されていない | エラー |
| `RETIRED_REFERENCE` | 現行仕様の関係が[廃止記録](../仕様と課題の履歴管理.md)にある ID を指す。履歴からの参照は対象外 | エラー |
| `UNKNOWN_REFERENCE` | 仕様内の関係が現行定義にも廃止記録にもない ID を指す | エラー |
| `WRONG_ENDPOINT_KIND` | 関係の始点または終点が、関係型で許された種別に合わない | エラー |
| `DUPLICATE_RELATION` | 始点 ID・関係型・終点 ID がすべて一致する関係を重ねて記述した | 警告 |

定義元のファイルと位置は読み込み時に取得される。主所属が欠けている場合は専用の診断が一つ返される。未定義の参照先は種別検査から除かれる。ID が重複していれば両方の定義位置が示され、参照の解決は保留される。こうして、ファイル内の記述順で採用する定義が変わるのを防ぐ。

### 検査の順序と継続条件

[対象版と読み方](../仕様の版と互換性.md)を先に確かめる。対応する規約を選べたときは、次の順序で検査する。

1. 入力を解析し、ファイルと項目の位置を記録する。構文が壊れている場合は読込失敗を報告する。読み取れなかった範囲に対する参照は未定義と断定しない。
2. 各定義の必須項目と型を検査し、すべての定義から ID の索引を作る。後に記述した定義への参照も解決する。
3. 所属先と意味的関係を解決し、接続できる種別を検査する。前提が欠けた検査は未実施と明示する。
4. エラーがあれば CLI は失敗を返し、その入力を使う影響探索、ケース評価、検証済み文書の生成を中断する。直前の成功結果は対象版付きの履歴として残す。警告だけなら処理を続け、重複した辺は一つにまとめる。

初期の所属階層はプロジェクト、ドメイン、要素の順に固定する。ドメイン同士の親子関係を導入する際に、循環と親の一意性を検査する。意味的関係については関係型ごとに循環の可否を判断する。

## 修正箇所が分かる診断

E-014 の `applies` の参照先を E-013 から未定義の E-999 に変更したと仮定する。次に、構造化後の入力を想定した表示例を示す。ファイル名と項目には説明用の表記を使う。

| 項目 | 期待する値 |
| --- | --- |
| コードと重大度 | `UNKNOWN_REFERENCE`、エラー |
| 修正対象の要素 | [E-014](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-014.md) |
| 定義元 | `validation.json#/elements/0/relationships/0/target` |
| 関係型と指定値 | `applies`、E-999 |
| 説明 | [E-014](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-014.md) の適用先 E-999 が見つかりません。ルールの ID と定義を確認してください。 |

CLI の文章とエージェント向けの構造化出力は、同じ診断記録から作られる。ID 自体が欠けている場合は対象 ID が空になるが、定義位置を手掛かりに修正できる。検証ごとに入力と検証器の版が記録される。同じ入力と規則を使えば、定義元、項目位置、コードの順に並んだ同じ診断が返される。

## 自己適用で固定する期待値

基準例では、検証ドメインの機能 E-014 がルール E-013 を `applies` で参照し、データ E-015 を `produces` で生成する。ほかの必須項目と所属は有効とし、各行の変更を基準例に対して個別に試す。

| 入力の変更 | 期待する診断 | 後続処理 |
| --- | --- | --- |
| [E-013](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-013.md) を [E-014](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-014.md) より後に定義する | なし | 続行 |
| 適用先を E-999 にする | `UNKNOWN_REFERENCE` のみ。[E-014](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-014.md) の適用先を示す | 中断 |
| 適用先を [E-015](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-015.md) にする | `WRONG_ENDPOINT_KIND`。期待はルール、実際はデータ | 中断 |
| [E-013](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-013.md) を同じ ID でもう一つ定義する | `DUPLICATE_ID`。両方の位置を示す | 中断 |
| [E-014](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-014.md) の主所属を外す | `INVALID_MEMBERSHIP` のみ | 中断 |
| [E-014](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-014.md) から [E-013](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-013.md) への同じ適用関係を追加する | `DUPLICATE_RELATION`。探索結果の機能は1件 | 続行 |
| E-999 を指定した後で [E-013](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-013.md) に戻して再検証する | 今回の参照切れは0件。過去の診断と区別する | 続行 |

参照切れの例は E-016、修正後の再検証は E-017 に対応する。種別違いは E-013 の別の判定なので、独立した確認条件の候補とする。採用時には期待値をレビューし、検証器の出力をそのまま正解にしないようにする。

## 仕様を育てる途中での扱い

未確定の案、文章だけのルール、関連するテストが未登録の確認条件も、構造が有効なら読み込める。これらは[状態](status.md)として表示される。メモは ID を明示したときだけ共通の重複検査に含まれる。本文の書きかけや `related` の参照切れは仕様の検証を止めない。孤立した要素は抽出できるが、独立している理由や定義漏れの有無はレビューで確認する。

Issue の対象はプロジェクト内の Markdown にある `targets` から辿る。外部のテスト記録を取得できない場合は検証状況を「不明」とし、仕様内の未定義 ID と区別する。レビュー承認やマージを許す条件は、開発手順の合意後に定める。
