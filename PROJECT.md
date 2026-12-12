---
id: 20261212-101250-8WHV2WHT
kind: project
name: elastica
language: ja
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

検証器の実装は別の正本です。[検証手順](docs/metamodel.md#再現方法と限界)では、このリポジトリの `docs/` を入力にします。

## 原理と用途別の規約

[germen の最小規約案](elastica/germen/README.md)は一枚のテキストから試せます。[radix](elastica/radix/README.md) は個別に選べる管理規約です。用途ごとに規約を組み合わせて適用条件を定める体系を、ここでは [habitat](elastica/GLOSSARY.md#habitat) と呼びます。目的に応じて編んだ [serta](elastica/GLOSSARY.md#serta) から正本とその版を辿れるようにします。以下の開発規約は他の用途に自動適用しません。

## 最初の実践と開発方針

[ソフトウェア開発への適用](docs/software-development.md)として、まず elastica 自身の仕様を扱います。以下はこのプロジェクトでの運用です。日々の開発で見つけた疑問をメモし、変更の目的と判断の経緯を Issue に残します。開発者とエージェントが設計を議論し、合意した内容を仕様に反映します。

開発者は実装に着手する前に仕様の差分を確認し、実装の完了を判断する前にその版の仕様と実装・テストを照合します。

## Git での開発規約

- 当面は `main` の既存の作業ツリーで設計と開発を進める。Issue ごとのブランチ、追加の worktree、Merge Request は不要とする。
- エージェントは一つの目的に必要な変更をまとめ、差分と参照を確認した時点で、その都度ローカルにコミットする。独立してレビューできる変更は分ける。仕様案のコミットと採用の判断は区別する。
- 実装は Issue、レビュー記録、確認したコミット、対象 ID と受入条件を照合してから始める。ブランチ名から承認を推定しない。

## 次に確かめること

[初見の AI による試行](docs/issues/20261212_elasticaの適用方法.md#初見の-ai-による試行)では、この文書から手元の規約と更新先を辿れました。[読書会の更新試行](docs/issues/20261212_nemusの最小構成と知識体系の境界.md#読書会の更新試行)では、共有資料を誰が直すかを明記した場合に、担当する会だけを更新できました。次は既存の文書置き場がある場合とない場合で、正本を複製せずに導入できるかを確かめます。

ソフトウェア開発への適用では、次の判断が残っています。採否と確認結果は各 Issue に記録します。

| 論点 | 次の判断 |
| --- | --- |
| [業務タスクとデータ](docs/issues/ISSUE-001.md) | [関係型の変更案](docs/relationships.md)をどこまで採用するか |
| [ライフサイクルとアーカイブ](docs/issues/20261212-102218-HMHVFNRQDY.md) | [設計案](docs/lifecycle.md)で未承認の変更や廃止済みの仕様を現行の対象から除外し、履歴を辿れるか |
| [形式の版管理](docs/issues/ISSUE-004.md) | [Git コミットと整数案](docs/format-version.md)を比較し、版の特定と互換性の判定をどう行うか |

## 判断の経緯

[elastica が知識の育て方を扱うようになった経緯](docs/concept-history.md)に、差分からの引き継ぎ、知識の整理、規約を組み合わせる Habitat 案の背景を残しています。

- [ID の発行](docs/issues/ISSUE-005.md)と[参照先の表示](docs/issues/ISSUE-002.md)
- [提案ごとの採否と理由の記録](docs/issues/ISSUE-003.md)
- [メタモデルの宣言と検査処理の境界](docs/issues/20261212_メタモデルの自己記述とブートストラップ.md)
