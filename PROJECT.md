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

[germen](elastica/germen.md) を出発点に、人間と AI が共有する知識のあり方を実践から探ります。ここには原理、用途ごとの管理規約、適用例と判断の経緯を置きます。検証ツールの実装は別リポジトリ `検証用CLI` で管理します。

## このリポジトリで維持する範囲

elastica の原理、管理規約、自己仕様とその判断の経緯を一つの nemus として扱います。この文書が入口を兼ねます。

| 更新したいもの | 正本と案内 |
| --- | --- |
| 知識の扱い方 | [開発用の habitat](elastica/habitat/development.md) で作業に合う [radix](elastica/radix/development.md) を選ぶ |
| 仕様とモデル形式 | [自己仕様](docs/specs/) と [メタモデル](docs/metamodel/)。[仕様一覧](docs/spec-index.md)から対象を探す |
| 疑問や提案、採否の理由 | [メモ](docs/notes/inbox/) と [Issue](docs/issues/)。[記述規約](docs/authoring.md)に沿って更新する |

[プロジェクト単位の検査](docs/metamodel.md#プロジェクト単位の検査)は、このファイルの [`paths`](docs/specs/specification/E-061.md#ディレクトリの設定) から文書と規約を探し、仕様・Issue・開発規約の ID 参照を照合します。

## 原理と用途別の規約

[一枚から試す最小規約案](elastica/germen/README.md)と、[自己仕様64件の仕分け](docs/germen-boundary.md)で、共通の原理と開発固有の制約を区別しています。別の用途に広げるときは[規約の選び方](elastica/radix/README.md)を参照してください。以下はこのプロジェクトでの運用です。

## 最初の実践と開発方針

[ソフトウェア開発への適用](docs/software-development.md)として、まず elastica 自身の仕様を扱います。日々の開発で見つけた疑問をメモし、変更の目的と判断の経緯を Issue に残します。開発者とエージェントが設計を議論し、合意した内容を仕様に反映します。

開発者は実装に着手する前に仕様の差分を確認し、実装の完了を判断する前にその版の仕様と実装・テストを照合します。

## Git での開発規約

- 当面は `main` の既存の作業ツリーで設計と開発を進める。Issue ごとのブランチ、追加の worktree、Merge Request は不要とする。
- エージェントは一つの目的に必要な変更をまとめ、差分と参照を確認した時点で、その都度ローカルにコミットする。独立してレビューできる変更は分ける。仕様案のコミットと採用の判断は区別する。
- 実装は Issue、レビュー記録、確認したコミット、対象 ID と受入条件を照合してから始める。ブランチ名から承認を推定しない。

## 次に確かめること

[適用方法の六つの問い](docs/issues/20261212_elasticaの適用方法.md#六つの問いのまとめ)を踏まえ、[概念と規約の棚卸し](docs/issues/20261212_elasticaの適用方法.md#概念と規約の棚卸し)を行いました。次にメモを整理するときは、一枚の更新だけで足りたか、未解決の部分を元のメモに残す規約が役立ったかを確認します。

[進行中の Issue と終了済みの経緯](docs/lifecycle.md#一覧と履歴を読み分ける試行)を分けて確認できます。ソフトウェア開発への適用では、次の判断が残っています。採否と確認結果は各 Issue に記録します。

| 論点 | 次の判断 |
| --- | --- |
| [ライフサイクルとアーカイブ](docs/issues/20261212-102218-HMHVFNRQDY.md) | [設計案](docs/lifecycle.md)で未承認の変更や廃止済みの仕様を現行の対象から除外し、履歴を辿れるか |
| [形式の版管理](docs/issues/ISSUE-004.md) | [Git コミットと整数案](docs/format-version.md)を比較し、版の特定と互換性の判定をどう行うか |

## 判断の経緯

[elastica が知識の育て方を扱うようになった経緯](docs/concept-history.md)に、差分からの引き継ぎ、知識の整理、規約を組み合わせる Habitat 案の背景を残しています。

- [業務タスクとデータの関係型の採用範囲](docs/issues/ISSUE-001.md)
- [ID の発行](docs/issues/ISSUE-005.md)と[参照先の表示](docs/issues/ISSUE-002.md)
- [提案ごとの採否と理由の記録](docs/issues/ISSUE-003.md)
- [メタモデルの宣言と検査処理の境界](docs/issues/20261212_メタモデルの自己記述とブートストラップ.md)
