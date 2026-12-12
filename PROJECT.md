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

業務とシステムの仕様を育てながら、変更の影響を辿り、機械的に検証できる範囲を広げるための個人用の開発基盤です。

## 開発方針

最初の適用先は elastica 自身です。日々の開発で見つけた疑問をメモし、変更の目的と判断の経緯を Issue に残します。開発者とエージェントが設計を議論し、合意した内容を仕様に反映します。

開発者は実装に着手する前に仕様の差分を確認し、実装の完了を判断する前にその版の仕様と実装・テストを照合します。

## Git での開発規約

- 当面は `main` の既存の作業ツリーで設計と開発を進める。Issue ごとのブランチ、追加の worktree、Merge Request は不要とする。
- エージェントは一つの目的に必要な変更をまとめ、差分と参照を確認した時点で、その都度ローカルにコミットする。独立してレビューできる変更は分ける。仕様案のコミットと採用の判断は区別する。
- 実装は Issue、レビュー記録、確認したコミット、対象 ID と受入条件を照合してから始める。ブランチ名から承認を推定しない。
