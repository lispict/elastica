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

[germen](germen.md) を出発点に、人間と AI が共有する知識のあり方を実践から探ります。ここには原理、用途ごとの管理規約、適用例と判断の経緯を置きます。検証ツールの実装は別リポジトリ `検証用CLI` で管理します。

## 最優先の設計課題

[germen と radix の責務境界](issues/20261212_germenの最小構成とradixの責務境界.md)を検討しています。germen は単独で実践でき、radix は用途ごとに知識の育て方と使い方を定めます。目的に応じて取り出した [sucus](GLOSSARY.md#sucus) から正本を辿れるようにします。ここでの開発規約は他の用途に自動適用しません。

## 最初の実践と開発方針

[ソフトウェア開発への適用](docs/software-development.md)として、まず elastica 自身の仕様を扱います。以下はこのプロジェクトでの運用です。日々の開発で見つけた疑問をメモし、変更の目的と判断の経緯を Issue に残します。開発者とエージェントが設計を議論し、合意した内容を仕様に反映します。

開発者は実装に着手する前に仕様の差分を確認し、実装の完了を判断する前にその版の仕様と実装・テストを照合します。

## Git での開発規約

- 当面は `main` の既存の作業ツリーで設計と開発を進める。Issue ごとのブランチ、追加の worktree、Merge Request は不要とする。
- エージェントは一つの目的に必要な変更をまとめ、差分と参照を確認した時点で、その都度ローカルにコミットする。独立してレビューできる変更は分ける。仕様案のコミットと採用の判断は区別する。
- 実装は Issue、レビュー記録、確認したコミット、対象 ID と受入条件を照合してから始める。ブランチ名から承認を推定しない。
