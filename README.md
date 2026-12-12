# elastica

**知識を増やすのではなく、知識体系を育てる。**

elastica は、人間と AI が知識を共有し、使いながら更新していくための知識管理手法です。[elastica — germen](germen.md) に、その出発点となる考え方を記しています。

[概念辞書](GLOSSARY.md)では、germen と radix の違いや、知識の単位 folium とそのつながり pons の意味を、二枚の文書で説明しています。

## 二枚の文書で試す

[なぜ elastica と呼ぶのか](germen/examples/名前の由来.md) から読み始めてください。モチーフになった橋について疑問が湧いたら、本文のリンクを辿れます。[二枚に分けた理由](germen/README.md)も残しています。

## 次の対話に何が残るか

例えば「仕様の名前を変えると、参照も全部直すのか」という疑問が出たとします。

今の答えは[記述規約](docs/authoring.md#関係の差分をレビューする)にあります。参照には変わらない ID を使い、名前は各版の定義から読み取ります。なぜ別名を使わなかったのかは [ISSUE-002](issues/ISSUE-002.md) に残っています。次に同じ疑問が出たときは、必要に応じて理由まで辿れます。以前の会話を探す必要はありません。

新しい対話で例外が見つかったら、どの条件で答えが変わるかを確かめ、該当する知識を更新します。

## germen・radix・serta

[germen の最小規約案](germen/README.md)では、専用ツールも radix も使わず、一つの文書を更新する例を示しています。[radix](radix/README.md) は用途ごとに知識の育て方と使い方を定めます。今の目的に合わせて知識を選び、編み合わせたコンテキストを [serta](GLOSSARY.md#serta) と呼びます。

| radix | 扱うこと |
| --- | --- |
| [development](radix/development/radix.md) | 仕様と設計意図を結び、実装範囲を確かめる |
| [notes](radix/notes/radix.md) | 断片的な疑問を整理し、既存の知識に統合する |
| [memory](radix/memory/radix.md) | AI が観測と推測を区別し、新しい根拠で認識を更新する |

[プロジェクト方針](PROJECT.md)に沿って、最初に [ソフトウェア開発](docs/software-development.md) で実践しています。notes と memory は検討中です。[自己仕様64件の仕分け](docs/germen-boundary.md)に、原理として残す部分と用途別の制約をまとめました。

## 道具との関係

このリポジトリには原理、規約、適用例とその記録を置きます。テキストを読み書きできれば実践を始められます。検証を補助する **検証用CLI** は独立したリポジトリで開発します。Radial は知識のつながりを人間が探索するための表現です。

**Build by growing.**
