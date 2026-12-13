---
id: 20261212-101250-8WHV2WHT
kind: project
name: elastica
language: ja
paths:
  docs: docs
  elastica: elastica
inheritance: []
development:
  version_control: git
  commit_policy: reviewable_units
  branches:
    main:
      role: integration
---

# elastica

**Build by growing.**

[germen](elastica/germen.md) を出発点に、人間と AI が共有する知識のあり方を実践から探ります。ここには原理、用途ごとの管理規約、適用例と判断の経緯を置きます。検証ツールの仕様案と実装は別リポジトリ `検証用CLI` で管理します。

## このリポジトリで維持する範囲

elastica の原理、管理規約、自己仕様とその判断の経緯を一つの nemus として扱います。この文書が入口を兼ねます。

| 更新したいもの | 正本と案内 |
| --- | --- |
| 知識の扱い方 | [開発用の habitat](elastica/habitat/development.md) で作業に合う [radix](elastica/radix/README.md) を選ぶ |
| 仕様とモデル形式 | [自己仕様](docs/specs/) と [メタモデル](docs/metamodel/)。[仕様一覧](docs/spec-index.md)から対象を探す |
| 疑問や提案、採否の理由 | [メモ](docs/notes/inbox/) と [進行中の Issue](docs/issues/)、[保管した経緯](docs/archive/issues/)。[記述規約](docs/authoring.md)に沿って更新する |

[プロジェクト単位の検査](docs/metamodel.md#プロジェクト単位の検査)は、このファイルの [`paths`](docs/specs/specification/E-061.md#ディレクトリの設定) から文書と規約を探し、仕様・Issue・開発規約の ID 参照を照合します。

## このプロジェクトで知識を更新する

まず[一枚の文書](elastica/germen/README.md)で今の答えと留保を保ちます。次に同じ判断をする人が困ったところから、用途に合う規約を見直します。用語に迷ったら[概念辞書](elastica/GLOSSARY.md)、開発固有の条件を共通の原理に含めるか迷ったら[自己仕様の仕分け](docs/germen-boundary.md)を参照してください。

| 今回の問い | どこを見直すか |
| --- | --- |
| メモの一部だけ答えが出た | [notes](elastica/habitat/notes.md#既存のメモで試したこと) で、元の一枚を育てるか、使う場所に答えを移して問いを残すか判断する |
| 前に調べたことを今回も使えるか | [memory](elastica/habitat/memory.md#過去の観測を今回も使えるか) で、今回の条件でも使える結論と未確認の部分を分ける |
| 変更のどこまでを次の人に渡すか | [development](elastica/habitat/development.md#差分から漏れるものを確かめる) で、差分の前提と採否、確認後の変更を照合する |

[ソフトウェア開発への適用](docs/software-development.md)では、開発者とエージェントが設計を議論し、合意した内容を仕様に反映します。開発者は実装の前に仕様の差分を確認し、完了を判断する前にその版の仕様と実装・テストを照合します。

## Git での開発規約

- 当面は `main` の既存の作業ツリーで設計と開発を進める。Issue ごとのブランチ、追加の worktree、Merge Request は不要とする。
- エージェントは一つの目的に必要な変更をまとめ、差分と参照を確認した時点で、その都度ローカルにコミットする。独立してレビューできる変更は分ける。仕様案のコミットと採用の判断は区別する。
- 実装は Issue、レビュー記録、確認したコミット、対象 ID と受入条件を照合してから始める。ブランチ名から承認を推定しない。

## CLI の育て方

**elastica 本体の開発を優先し、日々の作業で必要になった CLI 機能はその都度追加します。** 手作業で代替できる場合も、必要な機能を追加して実際の作業に使います。

機能追加時のテストは、今回の作業を安全に実行でき、期待した結果が得られることの確認に絞ります。**網羅的なテストの整備や、今の作業に支障のない異常系の作り込みは後回しにします。** 気づいた点は `検証用CLI` の設計メモに残し、使い方が固まった段階で実際の利用例と合わせて再点検します。

## 次に確かめること

次の引き継ぎで、前の会話を読まずに **何を、どの版で、どこまで変更できるか** を説明できるか試します。[引き継ぎの例](elastica/habitat/development.md#抽出例関係差分の表示方法を確認する)を渡し、[確認条件](docs/specs/agent/E-042.md)に照らします。判断に足りなかった根拠は[元のメモ](docs/notes/inbox/context-extraction.md#残る問い)に戻します。

| 進行中の論点 | 分かったこと | 残る判断 |
| --- | --- | --- |
| [現在の作業と履歴](docs/issues/20261212-102218-HMHVFNRQDY.md#同じ仕様のどこまでを引き継ぐか) | 同じ仕様の中でも採用と保留は分かれる | [日常の操作](docs/lifecycle.md#日常の操作)で履歴を追加しても現行の影響候補や集計対象が変わらないか。完了9件は[保管済み](docs/issues/20261212-102218-HMHVFNRQDY.md#完了した9件の保管) |
| [形式の版管理](docs/issues/ISSUE-004.md#自己仕様の履歴で比較したこと) | 内容の改訂と記述規則の変更を履歴から区別できる | [同じ版の定義を使う案](docs/format-version.md#何の版を知りたいか)で進めるか、形式番号を導入するか |

## 判断の経緯

[適用方法の六つの問い](docs/archive/issues/2026/20261212_elasticaの適用方法.md#六つの問いのまとめ)と[概念と規約の棚卸し](docs/archive/issues/2026/20261212_elasticaの適用方法.md#概念と規約の棚卸し)から、今の規約に至った理由を辿れます。

[elastica が知識の育て方を扱うようになった経緯](docs/concept-history.md)に、差分からの引き継ぎ、知識の整理、規約を組み合わせる habitat 案の背景を残しています。

- [業務タスクとデータの関係型の採用範囲](docs/archive/issues/2026/ISSUE-001.md)
- [ID の発行](docs/archive/issues/2026/ISSUE-005.md)と[参照先の表示](docs/archive/issues/2026/ISSUE-002.md)
- [提案ごとの採否と理由の記録](docs/archive/issues/2026/ISSUE-003.md)
- [メタモデルの宣言と検査処理の境界](docs/archive/issues/2026/20261212_メタモデルの自己記述とブートストラップ.md)
