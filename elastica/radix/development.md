---
references:
  - {id: 20261212-194006-2KECWC0YZ0, section: specification, specs: [E-045, E-061]}
  - {id: 20261212-194006-XB652GKPPW, section: issue, specs: [E-046, E-047]}
  - {id: 20261212-194006-Y531AFYNR1, section: review, specs: [E-033]}
  - {id: 20261212-194006-WJDKWHMWB3, section: impact, specs: [E-053]}
  - {id: 20261212-194006-62MK13VJYF, section: handoff, specs: [E-040]}
---

# 開発で使う radix

変更について知りたいことから、該当する節を選ぶ。以下の見出しは参照先で、作業順は定めない。冒頭の [`references`](../../docs/metamodel.md#開発規約から仕様を辿る) は各節に対応する自己仕様を指す。採否は参照先の `decision` で確認する。

## specification

どの仕様を直すか。[記述規約](../../docs/authoring.md#仕様候補にする)と[メタモデル](../../docs/metamodel.md)で要素の種別、主所属、関係の端点を確かめる。

## issue

何を変えたいか、どの案を選んだか。[起点の Issue](../../docs/authoring.md#issue-を通じて変更を相談する)から対象仕様を ID で辿り、[提案ごとの判断と理由](../../docs/authoring.md#提案ごとの判断を残す)を同じ Issue に残す。未決の案を起票だけで採用扱いにしない。

終了を判断するには、対象 Issue の完了条件と残件を確認する。全 Issue に共通する終了条件は未確定。条件が書かれていなければ、確認案を示して判断を求める。[完了・再開の手順案](../../docs/lifecycle.md#issue-を完了再開する)は状態の記録方法を扱う。[終了と仕様の採用](../../docs/specs/開発の進め方/仕様のレビューと採否.md#issue-の終了と仕様の採用)は別々に確認し、終了したことだけで実装に進まない。

## review

どの版のどこまでを確認したか。[レビュー記録の案](../../docs/specs/開発の進め方/仕様のレビューと採否.md#仕様レビューの記録)では、確認したコミットと、Issue 内の判断キーを照合する。後から加わった変更に以前の承認を広げない。

## impact

変更の影響がどこに及び得るか。[関係の型と方向](../../docs/relationships.md)で判断する。単なる関連メモから変更の伝播を推定しない。

## handoff

何を渡せば作業を始められるか。[引き継ぎ情報の案](../../docs/specs/開発の進め方/実装への引き継ぎ.md#ワーカーへの引き継ぎ情報)では、Issue とレビュー記録から確認済みの版、対象 ID、受入条件を特定する。[serta](../habitat/development.md#serta) に調査目的で含めた情報と、実装してよい範囲を区別する。
