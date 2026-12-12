# elastica

**知識を増やすのではなく、知識体系を育てる。**

elastica は、人間と AI が知識を共有し、使いながら更新していくための知識管理手法です。[elastica — germen](elastica/germen.md) に、その出発点となる考え方を記しています。

初めての方は下の二枚から、作業を再開する方は [次に確かめること](PROJECT.md#次に確かめること)から読めます。

## 二枚の文書で試す

[名前の由来](elastica/germen/examples/名前の由来.md)から、[生きた根の橋](elastica/germen/examples/生きた根の橋.md)へ進んでみてください。橋の観察に新しい発見があったとき、どちらを書き直すでしょうか。

観察記録だけを更新すれば、命名の意図をそのまま残せます。[二枚に分けた経緯](elastica/germen/README.md)と、同じ例で[基本概念を読む](elastica/GLOSSARY.md#二枚の文書で読む)ところまで、専用の道具は要りません。

## 次の対話に何が残るか

例えば「仕様の名前を変えると、参照も全部直すのか」という疑問が出たとします。

今の答えは[記述規約](docs/authoring.md#関係の差分をレビューする)にあります。参照には変わらない ID を使い、名前は各版の定義から読み取ります。なぜ別名を使わなかったのかは [ISSUE-002](docs/issues/ISSUE-002.md) に残っています。次に同じ疑問が出たときは、必要に応じて理由まで辿れます。以前の会話を探す必要はありません。

新しい対話で例外が見つかったら、どの条件で答えが変わるかを確かめ、該当する知識を更新します。

## germen・radix・serta

[germen の最小規約案](elastica/germen/README.md)では、専用ツールも radix も使わず、一つの文書を更新する例を示しています。[radix](elastica/radix/README.md) は個別に選べる管理規約です。用途ごとに規約を組み合わせて適用条件を定める体系を、ここでは [habitat](elastica/GLOSSARY.md#habitat) と呼びます。今の目的に合わせて知識を選び、編み合わせたコンテキストを [serta](elastica/GLOSSARY.md#serta) と呼びます。

| habitat | 扱うこと |
| --- | --- |
| [development](elastica/habitat/development.md) | 仕様と設計意図を結び、実装範囲を確かめる |
| [notes](elastica/habitat/notes.md) | 断片的な疑問を整理し、既存の知識に統合する |
| [memory](elastica/habitat/memory.md) | AI が観測と推測を区別し、新しい根拠で認識を更新する |

[プロジェクト方針](PROJECT.md)に沿って、最初に [ソフトウェア開発](docs/software-development.md) で実践しています。notes と memory は検討中です。[自己仕様64件の仕分け](docs/germen-boundary.md)に、原理として残す部分と用途別の制約をまとめました。

## 道具との関係

このリポジトリには原理、規約、適用例とその記録を置きます。テキストを読み書きできれば実践を始められます。検証を補助する **検証用CLI** は独立したリポジトリで開発します。Radial は知識のつながりを人間が探索するための表現です。

**Build by growing.**
