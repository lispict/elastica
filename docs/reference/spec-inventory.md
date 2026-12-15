# elastica 自身の仕様棚卸し

この文書は初回の42件を記録したものです。表の ID は初期版の各仕様を指します。その後の議論を含む[自己仕様の一覧](../自己仕様一覧.md)から、現在の各仕様を参照できます。

[ソフトウェア開発の初期構想](software-development.md) をもとに、開発者が行う作業、必要な情報、システムの振る舞い、確認条件を自然言語で整理した初稿です。最初の自己適用では、参照切れの診断を一つ変更し、仕様レビューから実装レビューまで同じ期待を辿れるかを確かめます。

「方針」は初期コンセプトや開発シナリオに明記された内容、「案」は具体化にあたって補った提案です。実装状況やテストの合否は別に管理します。仮 ID は項目を指すための通し番号です。所属や名前を変更しても番号は維持します。

## 仕様管理

仕様の名前や保管場所が変わった後も、開発者がその仕様の意味と根拠を確認できるようにします。

| 仮 ID | 種類 | 状態 | 内容 |
| --- | --- | --- | --- |
| [E-001](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/specification/E-001.md) | 業務タスク | 方針 | 開発者は業務上の目的と作業を記述し、システムが担う部分を対応する機能に結び付ける。 |
| [E-002](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/specification/E-002.md) | データ | 方針 | 仕様要素は ID、名前、種別、説明、主所属、定義元を持つ。定義元から元の記述を開ける。 |
| [E-003](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/specification/E-003.md) | ルール | 方針 | 各要素に一意の ID を与え、改名やファイル移動の後も同じ ID で参照する。 |
| [E-004](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/specification/E-004.md) | ルール | 方針 | 要素の主所属は一つとする。複数領域が利用する共通要素は一度定義し、各利用元から参照する。 |
| [E-005](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/specification/E-005.md) | データ | 方針 | 意味的関係には参照元 ID、関係型、参照先 ID があり、参照を書いた箇所を特定できる。 |
| [E-006](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/specification/E-006.md) | ルール | 方針 | 判断待ちの事項と、内容が確定して文章で表現されている事項を区別する。確定した文章も段階的に形式化できる。 |
| [E-007](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/specification/E-007.md) | 機能 | 方針 | 仕様を読み込み、各 ID がどの要素を指すかを解決する。検証、探索、出力で同じ版のモデルを使う。 |
| [E-008](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/specification/E-008.md) | 機能 | 方針 | 検証済みのモデルから、要素 ID、説明、関係、検証の範囲を含む Markdown 文書を生成する。 |
| [E-009](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/specification/E-009.md) | ルール | 方針 | 外部 API の契約やソースコードで定義している内容は、仕様に重ねて書かず、定義箇所を参照する。 |
| [E-010](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/specification/E-010.md) | 確認条件 | 案 | 参照先の名前と定義ファイルだけを変更したとき、同じ ID に解決でき、定義元は移動後の場所を示す。 |

## 検証

仕様のどこに問題があり、どの範囲まで確認できたかを、開発者とエージェントが同じ結果から判断できるようにします。

| 仮 ID | 種類 | 状態 | 内容 |
| --- | --- | --- | --- |
| [E-011](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-011.md) | 業務タスク | 方針 | 開発者は仕様を変更した後、関連する機能と再実行すべきテストを調べ、修正後に再検証する。 |
| [E-012](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-012.md) | 機能 | 方針 | CLI から必須項目、値の型、ID の重複、所属先の存在を検査し、不備のある箇所を報告する。 |
| [E-013](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-013.md) | ルール | 方針 | 各参照先 ID は一つの要素を指し、その始点と終点の種別は関係型の定義に適合する。 |
| [E-014](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-014.md) | 機能 | 方針 | 参照整合性を検査し、参照先が存在しない場合と、参照先の種別が許されていない場合を区別して報告する。 |
| [E-015](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-015.md) | データ | 方針 | 参照切れの診断は、診断コード、参照元の要素 ID、参照を書いたファイルと項目、原因の説明を含む。 |
| [E-016](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-016.md) | 確認条件 | 方針 | 正常な入力の参照先を一つだけ未定義 ID に置き換えると、CLI が失敗を返し、診断から変更した項目を特定できる。 |
| [E-017](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-017.md) | 確認条件 | 案 | 参照を元に戻して再検証すると、今回の診断から参照切れが消え、更新した仕様書を出力できる。 |
| [E-018](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-018.md) | ルール | 方針 | 同じ入力と検証ルールなら同じ判定を返す。テストの登録、実行の有無、合否を区別する。 |
| [E-019](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-019.md) | 機能 | 方針 | 変更の種類に応じて関係型と探索方向を選び、再確認候補の ID と、各候補まで辿った経路を表示する。 |
| [E-020](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/verification/E-020.md) | 確認条件 | 案 | 参照整合性ルールを変更すると、そのルールを適用する機能と検証するテストが候補になる。作業順だけで結ばれた後続タスクは候補から外れる。 |

## 可視化

開発者が全体を見渡した後、調べたい仕様を見失わずに、その実装や検証結果まで辿れるようにします。

| 仮 ID | 種類 | 状態 | 内容 |
| --- | --- | --- | --- |
| [E-021](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/visualization/E-021.md) | 業務タスク | 方針 | 開発者は仕様を起点に、関連する機能、実装、テスト、変更の理由を記した Issue を調べる。 |
| [E-022](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/visualization/E-022.md) | 機能 | 方針 | Unified Radial は、仕様と開発活動を一つの円に配置し、領域を横断する関係を表示する。 |
| [E-023](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/visualization/E-023.md) | 機能 | 方針 | Split Radial は、複数の円に領域を分け、一つの円で選んだ要素の関連先を他の円でも強調する。 |
| [E-024](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/visualization/E-024.md) | 機能 | 方針 | Focus Radial は、選択した Issue やドメインに関係する要素と経路を表示し、戻ると直前の配置と選択を復元する。 |
| [E-025](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/visualization/E-025.md) | ルール | 方針 | 表示形式、区画の基準、強調の条件は独立して選べる。区画を変えても要素 ID と意味的関係を維持する。 |
| [E-026](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/visualization/E-026.md) | 機能 | 方針 | 統合と分割を滑らかに切り替え、移動中の要素に接続線の両端が追従する。 |
| [E-027](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/visualization/E-027.md) | ルール | 方針 | 線を束ねた場合も、個別の関係の向き、関係名、相手の ID を確認できる。描画上の中継点は影響経路に含めない。 |
| [E-028](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/visualization/E-028.md) | 確認条件 | 方針 | 統合表示でルールを選び、分割表示で機能とテストを確認し、関連 Issue に集中して戻る。選び直さずに CLI と同じ影響経路を確認できる。 |

## 開発管理

開発者が、変更を提案した理由から、レビューした仕様の版、取り込まれた実装、ビルド結果までを追跡できるようにします。

| 仮 ID | 種類 | 状態 | 内容 |
| --- | --- | --- | --- |
| [E-029](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/development/E-029.md) | 業務タスク | 方針 | 開発者は変更の目的と対象を Issue に記述する。 |
| [E-030](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/development/E-030.md) | 業務タスク | 方針 | 作業用の Git worktree を用意し、どの Issue を扱う場所かを確認する。 |
| [E-031](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/development/E-031.md) | 機能 | 案 | 選択した仕様から Issue を起票し、後から Issue と対象の仕様を双方向に辿れる。 |
| [E-032](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/development/E-032.md) | 業務タスク | 方針 | 開発者は実装前に仕様コミットの差分を読み、Issue の目的と設計上の合意を満たすか判断する。 |
| [E-033](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/development/E-033.md) | データ | 案 | 仕様レビューの記録から、対象の Issue、確認したコミット、判断、保留事項を特定できる。 |
| [E-034](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/development/E-034.md) | 業務タスク | 方針 | 開発者は Merge Request で、実装とテストを確認済みの仕様および受入条件と照合する。 |
| [E-035](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/development/E-035.md) | 業務タスク | 方針 | 開発者はレビューした変更をマージし、取り込んだリビジョンのビルド結果を確認する。 |
| [E-036](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/development/E-036.md) | 確認条件 | 案 | ビルド結果から、マージした変更、確認済みの仕様コミット、起点の Issue を順に特定できる。 |

## エージェント

設計時に合意した内容を、別のセッションで実装を担当するワーカーに伝え、開発者が結果をレビューできるようにします。

| 仮 ID | 種類 | 状態 | 内容 |
| --- | --- | --- | --- |
| [E-037](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/agent/E-037.md) | 業務タスク | 方針 | 開発者は設計セッションを開始し、エージェントと対象の Issue と worktree を確認する。 |
| [E-038](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/agent/E-038.md) | 業務タスク | 方針 | 開発者とエージェントは設計を議論し、採用理由、検討した代替案、保留した判断を記録する。 |
| [E-039](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/agent/E-039.md) | 業務タスク | 方針 | 設計を担当するエージェントは合意した変更を仕様に反映し、レビューできる単位でコミットする。 |
| [E-040](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/agent/E-040.md) | データ | 案 | ワーカーへの引き継ぎには、Issue、確認済みの仕様コミット、対象の要素 ID、受入条件を含める。 |
| [E-041](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/agent/E-041.md) | 業務タスク | 方針 | ワーカーは開発者が確認した版を参照して実装し、変更内容とテスト結果をレビューに渡す。 |
| [E-042](https://github.com/lispict/elastica/blob/915ef9c13d9b5aebfe57c2cd72e047f593b452d9/specs/agent/E-042.md) | 確認条件 | 案 | 新しいセッションのワーカーが、設計時の会話を読み返さずに、作業対象、仕様の版、完了条件を引き継ぎから特定できる。 |

## 最初の変更を追ってみる

「参照切れの診断に定義位置を追加する」という Issue を例に、仕様レビューで期待する結果を決める手順を示します。

1. **変更の理由を確認する。** 診断に未定義 ID しか出ないと、開発者はどの参照を直すか探す必要がある。Issue（E-029）にこの状況を記載する。
2. **診断の仕様をレビューする。** 変更対象は診断の内容（E-015）。参照の有効性を決めるルール（E-013）は同じまま、診断を出す機能（E-014）と参照切れの確認条件（E-016）、その条件を確かめるテストを見直す。
3. **期待結果を固定する。** テスト用の複製で、E-014 が適用するルールの参照先を E-013 から未定義の E-999 に変える。参照元は E-014、未定義の参照先は E-999 で、修正箇所は E-014 のルール参照欄に当たる。診断コードの具体名と位置の表記はレビューで決める。
4. **別のセッションに渡す。** 確認した仕様の版と上記の期待を引き継ぎ（E-040）に含め、ワーカーが実装する。開発者は Merge Request（E-034）で、参照を壊した場合と直した場合（E-017）の結果を照合する。

この例では「参照が有効か」と「どこを直すよう伝えるか」は独立して変更できます。関係型を決める際は、テストがルールの判定と診断の内容の両方を検証する場合を扱えるか確認します。

## 次の設計で判断すること

- **仕様の単位**　E-016 のような確認条件と、その条件を実行するテストを、いつ別々の要素として扱うか。
- **関係の向き**　E-014 が E-013 を「適用する」、E-015 を「生成する」と記述した場合に、各変更から再確認対象をどう辿るか。
- **レビューの有効範囲**　仕様の確認をどこに記録し、作業中に新しい仕様コミットができた場合に何を再確認するか。
- **操作の担当**　Issue、worktree、セッション、マージの各操作について、開発者が直接行う範囲と elastica から実行する範囲をどこで分けるか。
