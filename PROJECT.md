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

人間と AI が知識を共有し、使いながら更新する方法を、このプロジェクト自身で試します。合意した仕様の差分と判断記録から、別の AI が前の会話なしに実装と検証を進められる状態を目指します。

## このプロジェクトの運用

| 担当 | 役割 |
| --- | --- |
| 開発者 | 目的と優先順位を示し、意味と留保を確認して、仕様や規約の採否を決める |
| AI エージェント | 日々の文書管理を担い、合意した内容に沿って仕様や規約を更新する。参照と判断記録を維持し、検証用CLI で整合性を検査する |

## 作業を始めるとき

- 規約は `paths.elastica` の下にある。原理は `germen.md`、用途別の選択は `solum/`、個別の規約は `radix/` を読む。
- 文書は `paths.docs` の下にある。仕様は `specs/`、形式は `metamodel/`、書き方は [メモと仕様の書き方](docs/メモと仕様の書き方.md)を参照する。
- 疑問は `notes/inbox/` に残す。作業中の Issue は `issues/` から探し、終了分は必要に応じて1件ずつ `archive/issues/` に年別保管する。

## Git での開発規約

- 当面は `main` の既存の作業ツリーを使う。個別のブランチ、worktree、Merge Request は不要。
- AI は差分と参照を確認し、独立してレビューできる単位でその都度ローカルコミットする。ブランチ名やコミットから承認を推定しない。
- 仕様はリポジトリと完全なコミット ID で特定し、同じ版の定義で読む。実装前に Issue、レビュー記録、対象 ID、受入条件を照合する。
- 開発者は実装前に仕様差分を確認し、完了前にその版の仕様と実装・テストを照合する。

## CLI の育て方

elastica 本体を優先する。実行コードは別リポジトリ `検証用CLI` で管理し、手作業で代替できても必要な機能はその都度追加して使う。テストは今回の作業に必要な範囲に絞る。支障のない異常系は CLI 側の設計メモに残し、網羅的なテストと合わせて後で見直す。
