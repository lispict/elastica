# 開発で使う radix

変更について知りたいことから、該当する節を選ぶ。以下の見出しは参照先で、作業順は定めない。

## specification

どの仕様を直すか。[記述規約](../../docs/authoring.md#仕様候補にする)と[メタモデル](../../docs/metamodel.md)で要素の種別、主所属、関係の端点を確かめる。

## issue

何を変えたいか、どの案を選んだか。[起点の Issue](../../docs/authoring.md#issue-を通じて変更を相談する)から対象仕様を ID で辿り、[提案ごとの判断と理由](../../docs/authoring.md#提案ごとの判断を残す)を同じ Issue に残す。未決の案を起票だけで採用扱いにしない。

## review

どの版のどこまでを確認したか。[レビュー記録の案](../../docs/specs/development/E-033.md)では、確認したコミットと、Issue 内の判断キーを照合する。後から加わった変更に以前の承認を広げない。

## impact

変更の影響がどこに及び得るか。[関係の型と方向](../../docs/relationships.md)で判断する。単なる関連メモから変更の伝播を推定しない。

## handoff

何を渡せば作業を始められるか。[引き継ぎ情報の案](../../docs/specs/agent/E-040.md)では、Issue とレビュー記録から確認済みの版、対象 ID、受入条件を特定する。[serta](../habitat/development.md#serta) に調査目的で含めた情報と、実装してよい範囲を区別する。
