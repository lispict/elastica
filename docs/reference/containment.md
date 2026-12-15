# 所属とドメイン境界の設計案

各仕様要素の主所属は、**その仕様の意味や受入条件を決める領域**とする。例えば、診断を Radial に表示する場合も、診断にどの情報が必要かは検証ドメインで決める。表示の仕方は可視化ドメインで定義する。

## 初期の所属階層

[棚卸し](spec-inventory.md) の42件を、プロジェクト → ドメイン → 仕様要素の3階層に置く。プロジェクトとドメインを単位に要素をまとめる。各ドメインには[5種類の仕様要素](element-types.md)を混在させられる。

| ドメイン | この領域で決めること | 初回棚卸しの要素 | 件数 |
| --- | --- | --- | ---: |
| 仕様管理 | 何を定義し、どう識別・参照・文書化するか | [E-001〜E-010](spec-inventory.md#仕様管理) | 10 |
| 検証 | 何を検査し、どの診断や再確認候補を返すか | [E-011〜E-020](spec-inventory.md#検証) | 10 |
| 可視化 | 何をどう配置し、選択や経路をどう保つか | [E-021〜E-028](spec-inventory.md#可視化) | 8 |
| 開発管理 | 変更の目的、レビュー、マージ、ビルドをどう追跡するか | [E-029〜E-036](spec-inventory.md#開発管理) | 8 |
| エージェント | 設計をどう議論し、別の担当へ何を引き継ぐか | [E-037〜E-042](spec-inventory.md#エージェント) | 6 |

表の番号範囲は初回の内訳を示す。追加分を含む[自己仕様の一覧](../自己仕様一覧.md)では、各要素の主所属を基に分類する。要素の番号やファイルパスに所属の意味を持たせると、移動のたびに参照を書き換えなければならない。

## 境界で迷う例

| 対象 | 主所属を決める理由 | 他領域との接点 |
| --- | --- | --- |
| 意味的関係の定義 [E-005](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/specification/E-005.md) | 仕様管理が、参照を記述するために必要な情報を定める。 | 検証機能 [E-014](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-014.md) はその情報を読む。 |
| Markdown 生成 [E-008](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/specification/E-008.md) | 現在の用途は仕様の定義を人が読める文書にすることなので、仕様管理に置く。 | 検証後に文書を再出力できるかは検証の [E-017](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-017.md) で確認する。 |
| 仕様からの Issue 起票 [E-031](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/development/E-031.md) | 操作の目的は変更の起票と追跡なので、開発管理に置く。 | Radial は起票対象を選ぶ入口になる。 |
| レビュー記録 [E-033](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/development/E-033.md) と引き継ぎ [E-040](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/agent/E-040.md) | どの版を確認したかは開発管理が、ワーカーが着手するために必要な情報はエージェント領域が定める。 | 同じ仕様コミットを参照し、レビューの判断は記録元で確認する。 |

複数の領域で使う要素は一度だけ定義する。利用元には、何を読むか、どのルールを適用するかなどの[意味的関係](relationships.md)を記述する。二つの領域が同じ名前の仕様に異なる期待を持つ場合は、それぞれを独立して変更できるか確認し、必要なら仕様を分ける。

「共通」や「出力」に固有の目的やルールが生まれたときに、その領域を独立させるかどうかを判断する。例えば公開先別の承認や配布履歴を管理するようになれば、文書生成と公開業務の境界を再検討する。

## 同じ関係を Radial で辿る

検証機能 E-014 が意味的関係の定義 E-005 を読む例では、仕様には「E-014 → reads → E-005」の辺を1本だけ記述する。

| 操作 | 画面で確認できること |
| --- | --- |
| 統合表示をドメイン別に開く | [E-014](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-014.md) は検証、[E-005](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/specification/E-005.md) は仕様管理の区画に一度ずつ現れる。 |
| 種類別に切り替える | [E-014](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-014.md) は機能、[E-005](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/specification/E-005.md) はデータの区画に移る。詳細で元の主所属も読める。 |
| ドメインごとに円を分ける | 2つの円をまたぐ線を選ぶと、読み手が [E-014](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-014.md)、入力が [E-005](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/specification/E-005.md) だと分かる。 |
| 検証に集中する | [E-005](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/specification/E-005.md) は領域外の参照先として辿れる。絞り込みで隠れていれば、詳細に相手の ID と非表示の理由が示される。 |
| 元の表示に戻る | 選択した要素と直前の配置が復元される。 |

線を束ねるときは、現在の区画から表示用の木が作られる。ドメイン別の木では、線が検証、プロジェクト、仕様管理を経由して描かれる。影響探索では E-005 から `reads` を逆引きして E-014 に直接到達する。途中の区画は件数にも経路にも含まれない。

個別の Issue やテスト実行結果はそれぞれの管理先で付けた ID で識別する。複数ドメインに関係する Issue を統合表示のどこに置くかは、開発活動側の表示設計で決める。

## 所属を変更するときの確認条件

| 操作・入力 | 期待する結果 |
| --- | --- |
| 主所属が空、複数指定、または未知のドメイン ID | 構造エラーとして対象の要素 ID と所属の定義位置が示される。 |
| 同じ要素 ID を二つのドメインに定義 | 重複が報告され、両方の定義位置が示される。 |
| ドメインの表示名を変える | ドメイン ID と所属要素の集合は変わらない。 |
| 要素の主所属だけを変更 | 旧所属の件数が1減り、新所属が1増える。要素 ID、意味的関係、同じ変更条件での影響探索結果は変わらない。 |
| 所属要素が残るドメインを削除 | 未解決の所属が列挙される。要素の移動と削除を同じ変更に含めた場合は、変更後の全体をもとに判定される。 |

初期案では、プロジェクトからドメイン、ドメインから要素の2通りの親子関係を許す。サブドメインを導入する場合は、親の一意性、循環、プロジェクトからの到達可能性を検査する。階層を深くするかは、実際の探索で同じドメイン内に繰り返し必要になるまとまりがあるかを見て判断する。
