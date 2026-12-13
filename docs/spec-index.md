# elastica の自己仕様一覧

## 知りたいことから読む

| こんなとき | 最初に読むところ |
| --- | --- |
| メモの一部だけ仕様にしたい | [メモから仕様を育てる](software-development.md#メモから仕様を育てる) |
| レビュー後に新しい案が増えた。どこまで実装してよいか | [仕様レビューから実装への引き継ぎ](software-development.md#仕様レビューから実装への引き継ぎ) |
| 仕様を移動しても同じ ID を使えるか | [改名・移動と同一性](identity.md) |
| 完了した Issue の判断を辿りたい | [現在の作業と履歴](lifecycle.md#一覧と履歴を読み分ける試行) |
| 参照が切れた。どこを直せばよいか | [診断から修正箇所を特定する](specs/verification/E-016.md) |
| 全体像と一つの仕様の周辺を見比べたい | [Radial の使い分け](software-development.md#radial-の役割と成立条件) |

ここには検討中の案も含まれます。**今の作業手順**は [PROJECT.md](../PROJECT.md)、**個別の提案の採否**は [Issue の判断記録](authoring.md#提案ごとの判断を残す)で確認してください。

## テーマから探す

一緒に読んで判断する仕様をまとめました。左から順に読むと、作業の目的から確認条件まで辿れます。各リンクで編集対象の定義を開けます。

### 仕様の基本

| テーマ | 読む順序 |
| --- | --- |
| 業務とシステムの対応 | [業務とシステムの対応を記述する](specs/specification/E-001.md) → [仕様要素](specs/specification/E-002.md) → [主所属と共有要素](specs/specification/E-004.md) → [意味的関係](specs/specification/E-005.md) → [業務タスクからシステムが支援する範囲を特定できる](specs/specification/E-059.md) |
| IDと正本の管理 | [情報の正本と参照](specs/specification/E-009.md) → [プロジェクト内の識別と同一性](specs/specification/E-003.md) → [改名や移動の後も参照を解決できる](specs/specification/E-010.md) |
| プロジェクト設定と仕様の読み込み | [プロジェクト情報](specs/specification/E-061.md) → [仕様ファイルの記述規約](specs/specification/E-045.md) → [仕様の読込と参照解決](specs/specification/E-007.md) → [形式移行後も仕様の内容を維持できる](specs/verification/形式移行後も仕様の内容を維持できる.md) |
| メモから仕様への整理 | [自由記述のメモ](specs/specification/E-043.md) → [メモを仕様候補に育てる](specs/specification/E-044.md) → [確定度と形式化の区別](specs/specification/E-006.md) → [メモから合意した範囲だけを仕様候補にできる](specs/agent/E-056.md) → [メモが書きかけでも仕様を検証できる](specs/specification/E-058.md) |

### 開発の進め方

| テーマ | 読む順序 |
| --- | --- |
| Issueの起票と作業場所 | [変更の目的を Issue に記録する](specs/development/E-029.md) → [プロジェクト内の Issue](specs/development/E-046.md) → [選択した仕様から Issue を起票する](specs/development/E-031.md) → [Issue の作業場所を用意する](specs/development/E-030.md) → [並行作業中に対象の Issue と作業場所を識別できる](specs/development/E-060.md) |
| 設計相談と仕様変更案 | [設計セッションを開始する](specs/agent/E-037.md) → [設計の選択肢を議論する](specs/agent/E-038.md) → [対話から仕様変更案を組み立てる](specs/agent/E-048.md) → [仕様変更案をコミットする](specs/agent/E-039.md) |
| 仕様のレビューと採否 | [実装前に仕様差分をレビューする](specs/development/E-032.md) → [仕様レビューの記録](specs/development/E-033.md) → [Issue の終了と仕様の採用](specs/development/E-047.md) → [一部だけ採用した提案の経緯を確認できる](specs/development/E-050.md) |
| 実装への引き継ぎ | [ワーカーへの引き継ぎ情報](specs/agent/E-040.md) → [確認済みの仕様に沿って実装する](specs/agent/E-041.md) → [別のセッションでも作業を開始できる](specs/agent/E-042.md) |
| 実装レビューとビルド | [Merge Request で実装をレビューする](specs/development/E-034.md) → [マージとビルド結果の確認](specs/development/E-035.md) → [ビルドから変更理由まで遡れる](specs/development/E-036.md) |
| 現在の作業と変更履歴 | [仕様と開発活動の状態を分ける](specs/specification/E-054.md) → [現在の作業と履歴の参照範囲](specs/specification/20261212-102218-N1B3Z6GPCA.md) → [履歴を残して現在の作業を絞り込める](specs/specification/20261212-102218-TPY53RHM58.md) → [仕様から変更の経緯を調べる](specs/visualization/E-021.md) → [仕様から変更の経緯と現在の作業を辿る](specs/visualization/E-049.md) |

### 検証

| テーマ | 読む順序 |
| --- | --- |
| 構造検証と仕様書の生成 | [CLI による構造検証](specs/verification/E-012.md) → [構造エラーと警告の扱い](specs/verification/E-051.md) → [仕様書の生成](specs/specification/E-008.md) → [修正後の再検証と文書出力](specs/verification/E-017.md) |
| 参照エラーの診断 | [参照整合性ルール](specs/verification/E-013.md) → [参照整合性検証](specs/verification/E-014.md) → [参照切れの診断](specs/verification/E-015.md) → [参照切れから修正箇所を特定できる](specs/verification/E-016.md) → [参照先の種別違いを識別できる](specs/verification/E-055.md) |
| 変更の影響範囲 | [変更後に再確認する](specs/verification/E-011.md) → [変更の影響を辿る条件](specs/verification/E-053.md) → [変更影響の探索](specs/verification/E-019.md) → [ルール変更の再確認候補を特定できる](specs/verification/E-020.md) |
| 検証結果とテスト記録 | [判定の再現性と検証記録](specs/verification/E-018.md) → [テストの実行記録](specs/verification/E-052.md) → [旧版の成功と現行版の未実行を区別できる](specs/verification/E-057.md) |

### 可視化

| テーマ | 読む順序 |
| --- | --- |
| Radialの表示形式 | [Unified Radial による全体表示](specs/visualization/E-022.md) → [Split Radial による領域間の比較](specs/visualization/E-023.md) → [Focus Radial による対象の絞り込み](specs/visualization/E-024.md) |
| Radialの切り替えと経路の追跡 | [表示形式と区画と強調の独立性](specs/visualization/E-025.md) → [統合表示と分割表示の連続的な切り替え](specs/visualization/E-026.md) → [線の束ね方と影響経路の区別](specs/visualization/E-027.md) → [表示を切り替えても調査を継続できる](specs/visualization/E-028.md) |

## メモからビルドまでの仕様案を辿る

1. [自由なメモ](specs/specification/E-043.md)に疑問を残し、[設計相談](specs/agent/E-038.md)で採用範囲と保留事項を決める。
2. [Issue](specs/development/E-046.md) に変更の背景と対象 ID を記録し、[エージェントが組み立てた差分](specs/agent/E-048.md)を読む。[合意した範囲だけが反映されたか](specs/agent/E-056.md)を確かめる。
3. [仕様レビュー](specs/development/E-032.md)で基準の版を決め、[引き継ぎ情報](specs/agent/E-040.md)だけで別セッションのワーカーが[作業を始められるか](specs/agent/E-042.md)を確かめる。
4. [実装をレビュー](specs/development/E-034.md)し、[ビルド結果から起点の Issue を辿る](specs/development/E-036.md)。[一部を見送った理由](specs/development/E-050.md)も仕様から確認する。

この順序は業務シナリオです。変更影響の探索には各ファイルに明記した[関係型](relationships.md)を使います。

## レビューで決めること

- **作業開始**　現在は [main での運用](../PROJECT.md#git-での開発規約)です。並行作業が必要になったときに、追加の worktree とセッションの開始を誰が指示するか検討します（E-030、E-037）。
- **承認の記録**　提案ごとの判断は Issue の `decisions` に残します。仕様レビュー全体の記録をどこに置き、作業中に基準の版が変わったらどの範囲を再確認するか（E-033、E-041）。
- **自動判定の範囲**　参照先の欠落と種別違いをどの診断コードと位置表記で判別するか（E-016、E-055）。[診断案](constraints.md)を使って比較する。

## 定義を確認・編集する

下の表は [初回の棚卸し](spec-inventory.md) から育てた仕様の索引です。各リンク先の本文と YAML を編集します。仕様全体の判断状態は冒頭の `decision` にあります。例えば [プロジェクト内の識別と同一性](specs/specification/E-003.md) は承認済みです。提案の一部を採用しても、仕様全体が承認されたとは限りません。

開発固有の規約と共通の原理を分けて読むには、[自己仕様と基本概念の対応](germen-boundary.md#現在の自己仕様をどう読むか)を参照してください。

## 仕様管理（19件）

| ID | 種類 | 仕様 |
| --- | --- | --- |
| E-001 | 業務タスク | [業務とシステムの対応を記述する](specs/specification/E-001.md) |
| E-002 | データ | [仕様要素](specs/specification/E-002.md) |
| E-003 | ルール | [プロジェクト内の識別と同一性](specs/specification/E-003.md) |
| E-004 | ルール | [主所属と共有要素](specs/specification/E-004.md) |
| E-005 | データ | [意味的関係](specs/specification/E-005.md) |
| E-006 | ルール | [確定度と形式化の区別](specs/specification/E-006.md) |
| E-007 | 機能 | [仕様の読込と参照解決](specs/specification/E-007.md) |
| E-008 | 機能 | [仕様書の生成](specs/specification/E-008.md) |
| E-009 | ルール | [情報の正本と参照](specs/specification/E-009.md) |
| E-010 | 確認条件 | [改名や移動の後も参照を解決できる](specs/specification/E-010.md) |
| E-043 | データ | [自由記述のメモ](specs/specification/E-043.md) |
| E-044 | 業務タスク | [メモを仕様候補に育てる](specs/specification/E-044.md) |
| E-045 | ルール | [仕様ファイルの記述規約](specs/specification/E-045.md) |
| E-054 | ルール | [仕様と開発活動の状態を分ける](specs/specification/E-054.md) |
| E-058 | 確認条件 | [メモが書きかけでも仕様を検証できる](specs/specification/E-058.md) |
| E-059 | 確認条件 | [業務タスクからシステムが支援する範囲を特定できる](specs/specification/E-059.md) |
| E-061 | データ | [プロジェクト情報](specs/specification/E-061.md) |
| 20261212-102218-N1B3Z6GPCA | ルール | [現在の作業と履歴の参照範囲](specs/specification/20261212-102218-N1B3Z6GPCA.md) |
| 20261212-102218-TPY53RHM58 | 確認条件 | [履歴を残して現在の作業を絞り込める](specs/specification/20261212-102218-TPY53RHM58.md) |

## 検証（16件）

| ID | 種類 | 仕様 |
| --- | --- | --- |
| E-011 | 業務タスク | [変更後に再確認する](specs/verification/E-011.md) |
| E-012 | 機能 | [CLI による構造検証](specs/verification/E-012.md) |
| E-013 | ルール | [参照整合性ルール](specs/verification/E-013.md) |
| E-014 | 機能 | [参照整合性検証](specs/verification/E-014.md) |
| E-015 | データ | [参照切れの診断](specs/verification/E-015.md) |
| E-016 | 確認条件 | [参照切れから修正箇所を特定できる](specs/verification/E-016.md) |
| E-017 | 確認条件 | [修正後の再検証と文書出力](specs/verification/E-017.md) |
| E-018 | ルール | [判定の再現性と検証記録](specs/verification/E-018.md) |
| E-019 | 機能 | [変更影響の探索](specs/verification/E-019.md) |
| E-020 | 確認条件 | [ルール変更の再確認候補を特定できる](specs/verification/E-020.md) |
| E-051 | ルール | [構造エラーと警告の扱い](specs/verification/E-051.md) |
| E-052 | データ | [テストの実行記録](specs/verification/E-052.md) |
| E-053 | ルール | [変更の影響を辿る条件](specs/verification/E-053.md) |
| E-055 | 確認条件 | [参照先の種別違いを識別できる](specs/verification/E-055.md) |
| E-057 | 確認条件 | [旧版の成功と現行版の未実行を区別できる](specs/verification/E-057.md) |
| 20261212-104306-AHTQFCBXXJ | 確認条件 | [形式移行後も仕様の内容を維持できる](specs/verification/形式移行後も仕様の内容を維持できる.md) |

## 可視化（9件）

| ID | 種類 | 仕様 |
| --- | --- | --- |
| E-021 | 業務タスク | [仕様から変更の経緯を調べる](specs/visualization/E-021.md) |
| E-022 | 機能 | [Unified Radial による全体表示](specs/visualization/E-022.md) |
| E-023 | 機能 | [Split Radial による領域間の比較](specs/visualization/E-023.md) |
| E-024 | 機能 | [Focus Radial による対象の絞り込み](specs/visualization/E-024.md) |
| E-025 | ルール | [表示形式と区画と強調の独立性](specs/visualization/E-025.md) |
| E-026 | 機能 | [統合表示と分割表示の連続的な切り替え](specs/visualization/E-026.md) |
| E-027 | ルール | [線の束ね方と影響経路の区別](specs/visualization/E-027.md) |
| E-028 | 確認条件 | [表示を切り替えても調査を継続できる](specs/visualization/E-028.md) |
| E-049 | 機能 | [仕様から変更の経緯と現在の作業を辿る](specs/visualization/E-049.md) |

## 開発管理（12件）

| ID | 種類 | 仕様 |
| --- | --- | --- |
| E-029 | 業務タスク | [変更の目的を Issue に記録する](specs/development/E-029.md) |
| E-030 | 業務タスク | [Issue の作業場所を用意する](specs/development/E-030.md) |
| E-031 | 機能 | [選択した仕様から Issue を起票する](specs/development/E-031.md) |
| E-032 | 業務タスク | [実装前に仕様差分をレビューする](specs/development/E-032.md) |
| E-033 | データ | [仕様レビューの記録](specs/development/E-033.md) |
| E-034 | 業務タスク | [Merge Request で実装をレビューする](specs/development/E-034.md) |
| E-035 | 業務タスク | [マージとビルド結果の確認](specs/development/E-035.md) |
| E-036 | 確認条件 | [ビルドから変更理由まで遡れる](specs/development/E-036.md) |
| E-046 | データ | [プロジェクト内の Issue](specs/development/E-046.md) |
| E-047 | ルール | [Issue の終了と仕様の採用](specs/development/E-047.md) |
| E-050 | 確認条件 | [一部だけ採用した提案の経緯を確認できる](specs/development/E-050.md) |
| E-060 | 確認条件 | [並行作業中に対象の Issue と作業場所を識別できる](specs/development/E-060.md) |

## エージェント（8件）

| ID | 種類 | 仕様 |
| --- | --- | --- |
| E-037 | 業務タスク | [設計セッションを開始する](specs/agent/E-037.md) |
| E-038 | 業務タスク | [設計の選択肢を議論する](specs/agent/E-038.md) |
| E-039 | 業務タスク | [仕様変更案をコミットする](specs/agent/E-039.md) |
| E-040 | データ | [ワーカーへの引き継ぎ情報](specs/agent/E-040.md) |
| E-041 | 業務タスク | [確認済みの仕様に沿って実装する](specs/agent/E-041.md) |
| E-042 | 確認条件 | [別のセッションでも作業を開始できる](specs/agent/E-042.md) |
| E-048 | 機能 | [対話から仕様変更案を組み立てる](specs/agent/E-048.md) |
| E-056 | 確認条件 | [メモから合意した範囲だけを仕様候補にできる](specs/agent/E-056.md) |
