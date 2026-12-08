-- Wave 30 evaluation suite (Cycles 286-295 — 30-Wave Milestone!):
--  286. Meta-discourse & concession ("to make matters worse", "on the bright side", "all things considered", "in hindsight", "let alone <NP>", "not to mention <NP>")
--  287. Relative & temporal clauses ("the next time <cl>", "the last time <cl>", "all that matters is that <cl>")
--  288. Endgame Titles & Collectibles ("Godslayer", "Planesbreaker", "Dawnbringer", "Swashbuckler Supreme", "Gryphon Heart", "Unchained", "Mindmender", "Immortal Redeemer", "endeavor seals", "radiant apex mount", "apex mounts")
--  289. PTS, Patch Notes & Combat Mechanics ("PTS patch notes", "class rework", "maintenance window", "rollback", "compensation")
--  295. Ja -> En outgoing chat (Wave 27)

dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/engine.lua")
local T = LoadEngine()

local passed, failed = 0, 0
local function check(input, got, want)
	if got == want then
		passed = passed + 1
	else
		failed = failed + 1
		print("FAIL: " .. input)
		print("  got:  " .. tostring(got))
		print("  want: " .. tostring(want))
	end
end

local CASES = {
	-- Cycle 286: Meta-discourse & concession
	{ "To make matters worse, the healer disconnected during execute", "さらに悪いことに、ヒーラーは処刑フェーズの間切断しました" },
	{ "On the bright side, we finally learned the third boss mechanics", "良い面を見ると、ついに3番目のボスギミックを学びました" },
	{ "All things considered, tonight was a really productive prog night", "すべてを考慮すると、今夜本当に生産的な攻略練習の日でした" },
	{ "In hindsight, we should have saved barrier for the second wave", "振り返ってみると、2番目の波のために障壁を保存するべきでした" },
	{ "He can barely clear normal, let alone veteran hard mode", "彼はノーマルをかろうじてクリアできます、ベテランハードモードは言うまでもなく" },
	{ "This build has insane survivability, not to mention huge cleave damage", "このビルドは正気じゃない生存力を持っています、巨大な対象の周囲も巻き込むダメージはもちろんのこと" },

	-- Cycle 287: Relative & temporal clauses
	{ "The next time the boss teleports, stack on the center pillar", "次にボスはテレポートするときは、中央に柱を固まってください" },
	{ "The last time we ran this trial, we cleared with zero deaths", "前回この試練を周回したときは、デスなしでクリアしました" },
	{ "All that matters is that everyone has fun and learns the fight", "大事なのはみんなは楽しみを持っていて、戦いを学ぶことだけです" },

	-- Cycle 288: Endgame Titles & Collectibles
	{ "Huge congrats on getting Godslayer and Planesbreaker!", "ゴッドスレイヤーとプレインズブレイカーをもらうこと本当におめでとうございます！" },
	{ "Our prog group is working on Dawnbringer and Swashbuckler Supreme", "私たちの攻略練習グループはドーンブリンガーとスワッシュバックラー・スプリームに取り組んでいます" },
	{ "Anyone interested in a Gryphon Heart or Unchained prog team?", "誰かがグリフォンハートか鎖を断ち切る者攻略練習チームに興味がありますか？" },
	{ "I finally saved enough endeavor seals for a radiant apex mount!", "ついにラディアントアペックスマウントのために十分なエンデバーシールを貯めました！" },
	{ "You can spend crown gems or seals of endeavor on apex mounts", "アペックスマウントでクラウン宝石か努力の証を使えます" },

	-- Cycle 289: PTS, Patch Notes & Combat Mechanics
	{ "Did you read the new PTS patch notes? Huge class rework coming", "新しいPTSパッチノートを読みましたか？来ている巨大なクラスリワーク" },
	{ "The megaserver maintenance window starts at 4 am EST", "メガサーバーメンテナンス時間は午前4時(EST)に始まります" },
	{ "Hopefully they give us some compensation after that rollback", "うまくいけば、彼らはそのロールバックの後で私たちに補償をあげます" },
}

for _, c in ipairs(CASES) do
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
end

-- Cycle 295: Ja -> En outgoing chat (Wave 27)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "さらに悪いことにヒーラーが切断しました", "to make matters worse, the healer disconnected" },
	{ "良い面を見るとギミックを覚えられました", "on the bright side, we learned the mechanics" },
	{ "振り返ってみると障壁を温存すべきでした", "in hindsight, we should have saved barrier" },
	{ "大事なのはみんなが楽しむことです", "all that matters is that everyone has fun" },
	{ "前回この試練をやったときはデスなしでした", "last time we ran this trial, we had zero deaths" },
	{ "次にボスがテレポートしたら中央に集合です", "next time the boss teleports, stack center" },
	{ "ゴッドスレイヤー取得おめでとうございます", "huge congrats on getting Godslayer!" },
	{ "ドーンブリンガーの攻略グループを探しています", "looking for a Dawnbringer prog group" },
	{ "エンデバーシールがやっと貯まりました", "I finally saved enough endeavor seals" },
	{ "新しいPTSパッチノートを読みましたか？", "did you read the new PTS patch notes?" },
	{ "大きなクラスリワークが来ます", "huge class rework is coming" },
	{ "メンテナンス時間は午前4時からです", "maintenance window starts at 4 am" },
	{ "ロールバックの補償があるといいですね", "hopefully we get compensation after the rollback" },
	{ "すべてを考慮すると良い攻略練習でした", "all things considered, it was a great prog night" },
}

for _, c in ipairs(JA_CASES) do
	local got = T.TranslateJaToEn(c[1])
	check(c[1], got, c[2])
end

print(string.format("wave30_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
