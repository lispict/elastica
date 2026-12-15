# 仕様要素の設計案

[仕様棚卸し](spec-inventory.md) の42件を、まず「業務タスク」「機能」「データ」「ルール」「確認条件」の5種類で扱う案を示す。開発者が項目を書くときは、**その項目を変更すると、何を見直す必要があるか**を手掛かりに種類と粒度を決める。

## 5種類の使い分け

| 種類 | 件数 | 記述するときの問い | 参照整合性の例 |
| --- | ---: | --- | --- |
| 業務タスク | 12 | 誰が、何を達成するために、どんな作業や判断をするか | 開発者が変更の影響を調べ、修正後に再検証する（[E-011](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-011.md)） |
| 機能 | 10 | システムは何を受け取り、どう振る舞うか | 参照先の欠落と種別の誤りを区別して報告する（[E-014](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-014.md)） |
| データ | 5 | どんな情報を扱い、何を読み取れる必要があるか | 診断には参照元 ID、定義位置、原因などが含まれる（[E-015](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-015.md)） |
| ルール | 8 | どんな条件が成り立つ必要があるか | 参照先が一意に決まり、関係の両端の種別がそれぞれ許容される（[E-013](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-013.md)） |
| 確認条件 | 7 | どんな状況で、何を観察できれば要求を満たすか | 参照先を未定義 ID に変えると CLI が失敗し、修正箇所が分かる（[E-016](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-016.md)） |

ドメインは「どこに属するか」、種類は「何を記述しているか」を表す。例えば検証ドメインだけでも、この5種類がすべて登場する。開発者とエージェントが同じ作業を担える場合は、担当を変えても同じタスクを参照できるようにする。

## 独立した ID を付ける基準

個別に変更・レビューする必要がある場合、他の要素から個別に参照される場合、または別々に合否を判定する必要がある場合は、独立した要素に分ける。判断に迷う間は一つの項目の説明として残し、分割するときに元の項目との対応を記録する。

| 棚卸しで迷う箇所 | 今回の扱いと理由 |
| --- | --- |
| Issue の起票（[E-029](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/development/E-029.md)、[E-031](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/development/E-031.md)） | 開発者が目的を書く作業と、選択した仕様から Issue を作る機能を分ける。Markdown を直接編集しても起票できる。 |
| 仕様要素（[E-002](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/specification/E-002.md)） | 情報の定義を主とする。「定義元を開ける」は操作の要求なので、ファイルへの移動機能を設計する時点で切り出す。 |
| 参照の有効性（[E-013](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-013.md)） | 参照先の一意性と種別の適合性は、同じルール内の二つの条件として記述する。個別に変更履歴や検証範囲を追う必要が出たら分ける。 |
| 検証の再現性（[E-018](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-018.md)） | 同じ入力から同じ判定を得ることと、テスト登録・実行・合否を区別することは独立して確認できる。構造化時に二つのルールへ分ける候補とする。 |
| 線の束ね方（[E-027](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/visualization/E-027.md)） | 選択時に関係を読めることは表示の確認条件、描画用の中継点を影響経路から除くことは探索のルールに分ける候補とする。 |
| 引き継ぎ（[E-040](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/agent/E-040.md)、[E-042](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/agent/E-042.md)） | 引き継ぐ情報と、その情報だけで別のワーカーが作業を開始できるかを分ける。必要項目が揃っていても、受入条件が曖昧な場合がある。 |

## 確認条件とテストをどう結ぶか

E-016 は仕様レビューで合意する期待を示す。具体的な入力と手順が決まった時点で、テストには個別に参照できる識別子を持たせる。既存のテストコードがあれば、その識別子を参照する。実行結果には、対象の版、実行したテスト、観察した値と合否を記録する。

| 対象 | [E-016](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-016.md) を確かめる例 |
| --- | --- |
| 確認条件 | 参照が切れたとき、CLI が失敗し、利用者が修正すべき参照元を特定できる。 |
| テスト例 A | 複製した入力で [E-014](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-014.md) の適用先を [E-013](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-013.md) から未定義の E-999 に変更する。失敗終了と、[E-014](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-014.md) の適用先を記述した位置が診断に含まれることを確認する。 |
| テスト例 B（複数ファイル対応時） | A の未定義 ID を保ち、参照元の [E-014](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-014.md) を別ファイルに移す。失敗終了と、診断が移動後のファイルと項目を指すことを確認する。 |
| 実行結果の読み方 | A が成功し B が未実行なら、移動後の定義位置を正しく報告できるかは未確認と表示する。 |

この例では、一つの確認条件に複数のテストが対応する。E-016 を満たしても、E-013 の「存在する参照先の種別が誤っている」場合は別途確認する必要がある。テストへのリンクだけでルール全体を検証済みと判断すると、未確認の条件を見落とす。

## 5種類で扱える範囲

42件は、各項目の主な意味に着目すれば5種類に分類できる。今回の棚卸しには、実装ファイルそのものや個別の実行結果を定義する行がない。次のような具体例が出たときに、仕様要素の種類を増やすかどうかを判断する。

- 複数のタスクが同じ業務目的を支え、目的の変更から対象タスクを探したくなったら、目的に ID を付ける。
- コード、Issue、テストを辿るときは、それぞれの管理先で付けた識別子を使う。外部で管理していない手動テストを共有する場合は、テスト定義を独立した種類として検討する。
- 診断の項目を定める E-015 はデータの定義として管理し、実行ごとに生成される診断はその版に対する記録として扱う。これにより、過去の失敗と現在の仕様を区別できる。

## 次に関係型で確かめること

診断の項目（E-015）を変更したとき、診断を生成する機能（E-014）と、その内容を確かめる条件（E-016）を特定できる必要がある。一方、参照の有効性（E-013）だけを変更した場合は、どの判定が変わるかによって再確認対象が変わる。この二つの変更例を使い、どの参照を明記し、どの向きに辿るかを検討する。
