# 仕様要素を結ぶ関係型の設計案

参照切れの診断に定義位置を追加するとき、どの機能を変更し、どのテストを再実行するか。[仕様棚卸し](spec-inventory.md) の E-013〜E-016 を使って、[5種類の仕様要素](element-types.md) を結ぶ関係と、その辿り方を提案する。

## 関係を記述する

矢印は「始点が終点に対して何をするか」の順に読む。各関係を始点側に一度記述し、終点側からの検索には逆引きを使う。例えば、機能に適用ルールを記述すれば、ルールを使う機能の一覧も得られる。

| 関係型 | 始点 → 終点 | 記述する事実 | 自己仕様での例 |
| --- | --- | --- | --- |
| `realizes` | 機能 → 業務タスク | 機能がタスクの全部または一部を実現する | [E-019](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-019.md) の影響探索が [E-011](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-011.md) の再確認対象の調査を支える |
| `reads` | 業務タスク・機能 → データ | 処理の入力として読む | [E-014](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-014.md) の検証が [E-005](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/specification/E-005.md) の意味的関係を読む |
| `applies` | 機能 → ルール | 処理の判定に使う | [E-014](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-014.md) が [E-013](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-013.md) の参照整合性ルールを適用する |
| `produces` | 業務タスク・機能 → データ | 処理の出力として生成する | [E-014](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-014.md) が [E-015](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-015.md) の診断を生成する |
| `references` | データ → データ | 記録中の識別子や参照から相手の記録を特定できる | [E-040](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/agent/E-040.md) の引き継ぎ情報から [E-033](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/development/E-033.md) のレビュー記録を特定する |
| `specifies` | 確認条件 → 業務タスク・機能・データ・ルールのいずれか | 対象について観察できる期待を具体化する | [E-016](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-016.md) が [E-015](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-015.md) の診断から修正箇所を特定できることを求める |
| `verifies` | テスト → 確認条件 | テストが確認する期待を示す | テスト例 A が [E-016](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-016.md) を確かめる |

最初の6型は仕様内の関係を表す。最後の `verifies` はテストの定義と仕様をつなぐ。既存のテストには管理先で付けた識別子を使い、仕様への対応を一度だけ記録する。テスト例 A は設計上の例として示す。実行した版や合否は実行記録に残す。

テストからルールへ直接つなぐ案も検討した。E-013 は参照先の一意性と種別の適合性を含むため、テストを直接結ぶだけでは、どちらを確認できるか分からない。間に確認条件を置けば、実装前に期待をレビューでき、同じ期待を複数の方法で確かめられる。

## ワーカーから仕様レビューを辿る

[ISSUE-001](../archive/issues/2026/ISSUE-001.md) で、業務タスクからデータへの `reads` と `produces`、データ間の `references` を採用した。ワーカーが使う情報と、その情報の根拠を分けて記述する。

| 辿る経路 | 分かること |
| --- | --- |
| [E-041](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/agent/E-041.md) → reads → [E-040](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/agent/E-040.md) | 実装タスクで引き継ぎ情報を読む |
| [E-040](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/agent/E-040.md) → references → [E-033](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/development/E-033.md) | 引き継ぎ情報からレビュー記録を特定できる |
| [E-040](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/agent/E-040.md) → references → [E-046](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/development/E-046.md) | 引き継ぎ情報から起点の Issue を特定できる |
| [E-033](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/development/E-033.md) ← produces ← [E-032](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/development/E-032.md) | レビュー記録を作るタスクを逆引きできる |

ここで E-046 は Issue の定義を指す。個々の引き継ぎには実際の Issue ID を記録する。単に本文で触れた相手や、作業順から推測した相手には `references` を付けない。例えば E-041 から E-040 への `references` は始点が業務タスクなのでエラーになる。入力には `reads` を使う。

## 参照切れの例

設計を検討するため、以下に関係を抜粋する。矢印は定義の向きを示す。

| 始点 | 関係型 | 終点 | 根拠 |
| --- | --- | --- | --- |
| [E-014](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-014.md) | reads | [E-005](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/specification/E-005.md) | 参照元・関係型・参照先を検査する |
| [E-014](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-014.md) | applies | [E-013](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-013.md) | 参照が有効かを判定する |
| [E-014](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-014.md) | produces | [E-015](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-015.md) | 参照切れの診断を出す |
| [E-016](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-016.md) | specifies | [E-013](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-013.md) | 参照先が存在しない場合を扱う |
| [E-016](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-016.md) | specifies | [E-014](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-014.md) | 参照切れを報告し、CLI が失敗を返すことを求める |
| [E-016](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-016.md) | specifies | [E-015](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-015.md) | 診断から参照元の修正箇所を特定できることを求める |
| テスト例 A | verifies | [E-016](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-016.md) | 参照先を未定義 ID に置き換え、終了結果と診断位置を照合する |

それぞれ別の変更で確認が必要になるため、E-016 から3本の関係を明示する。E-014 の入力をすべて辿っても、どの入力について E-016 が期待を述べているかは判別できない。

## 変更の影響を調べる

初期案では変更した要素を起点に、次の表の関係を逆向きに1段辿る。到達した確認条件からは、さらに `verifies` を逆引きして再実行候補を得る。候補から先は、利用者がその候補も変更対象に加えたときに改めて探索する。検証用CLI の `impact` はこの表の規則に従い、再確認の候補と、各候補に至る辺を返す。変更が必要かどうかは判定しない。`verifies` は仕様の外のテストとの関係なので、確認条件から先のテストは `impact` では探せない。

| 変更したもの | 見直すタスク・機能・データを探す | 見直す期待を探す |
| --- | --- | --- |
| 業務タスク | `realizes` | `specifies` |
| ルール | `applies` | `specifies` |
| データ | `reads`・`produces`・`references` | `specifies` |
| 機能 | 起点の機能自体 | `specifies` |
| 確認条件 | 適用なし | 起点の確認条件から直接テストを探す |

### 引き継ぎ情報の必須項目を変える場合

E-040 から `reads` を逆引きすると実装タスク E-041、`specifies` を逆引きすると確認条件 E-042 が見つかる。参照先の E-033 と E-046 には進まない。逆に E-033 の変更では、参照元の E-040 が候補になる。E-041 の再確認は E-040 も変更すると判断した段階で行う。

### 同じ関係を使って二つの変更を比べる

**診断に定義位置を追加する場合**は、E-015 から `produces` を逆引きして生成機能 E-014 を、`specifies` を逆引きして確認条件 E-016 を得る。再実行候補は「E-015 ← specifies ← E-016 ← verifies ← テスト例 A」の順に辿れる。E-014 が使う参照ルール E-013 まで自動で変更対象に加えると、出力形式の変更が判定の変更としても扱われてしまう。

**参照先として許す種別を変更する場合**は、E-013 から `applies` を逆引きして E-014 を得る。要素単位の探索では E-016 とテスト例 A も候補に挙がるが、両者は未定義 ID を扱う。変更した種別判定を確認するには「参照先が存在し、許可されない種別なら種別違いを報告する」という確認条件と、対応するテストが必要になる。

種別の変更だけで再確認の候補を自動的に絞り込むには、E-013 を分割するか、条件が対象とする判定を指定する方法が必要になる。初期案では候補の根拠が表示される。確認できる範囲はレビューで判断する。

## 読み込み時の検査と表示

- **定義の検査**　未定義 ID、未知の関係型、始点・終点の種別違いが報告される。例えば E-014 から E-015 への `applies` は、終点がデータなのでエラーになる。診断には参照元 ID と関係を書いた位置が含まれる。
- **複数の関係**　同じ型で複数の相手を指定できる。始点・関係型・終点がすべて同じ関係が重複すると、警告が出て、表示は1本にまとめられる。同じデータを読み書きする機能では、入力と出力の関係が両方表示される。
- **探索の根拠**　複数の経路で到達した候補は ID ごとに1件と数えられるが、根拠となる経路はすべて残る。所属階層、描画用の中継点、作業の前後関係は影響探索から除かれる。
- **Radial と CLI**　Radial では選択要素の入出辺を両方向に閲覧できる。影響を表示するときは CLI と同じ規則を使い、統合・分割・集中の各表示から候補 ID と経路を照合できるようにする。

## ほかの領域での確認

可視化では E-028 が統合・分割・集中の各機能（E-022、E-023、E-024）への期待を `specifies` で結べる。開発管理では E-031 が E-029 の起票を `realizes` で支える。エージェントへの引き継ぎでは E-042 が E-040 の情報で作業を始められるという期待を表せる。

一方、個別の Issue、レビュー済みコミット、ビルド結果は開発活動の記録に含まれる。これらを仕様と結ぶ関係型は、E-036 の追跡を題材に、各記録の管理先と識別子を決める段階で検討する。
