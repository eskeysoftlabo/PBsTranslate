-- Wave 34 evaluation suite (Cycles 326-335 — Idiomatic Verbs, Combat Phases, Curated Drops & Guild Social):
--  326. Idiomatic verbs ("pulled it off", "put up with", "Cyrodiil lag", "come up with", "keep up with", "healing check", "take it easy on")
--  327. Non-restrictive which & consequence ("which means", "which is why")
--  328. Combat mechanics & phases ("immune phase", "shield phase", "enrage timer", "DPS check")
--  329. Curated drops, sticker book & transmutation ("curated drops", "sticker book", "reconstructing", "transmute crystals", "light armor pieces", "monster shoulder")
--  330. Guild social & empathy chat ("long time no see", "glad you are back", "missed you guys", "what have you been up to lately?", "nothing much", "cannot complain")
--  335. Ja -> En outgoing chat (Wave 30)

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
	-- Cycle 326: Idiomatic verbs of effort & outcome
	{ "I cannot believe we actually pulled it off on the last pull!", "最後のプルで実はそれをやり遂げたと信じられません！" },
	{ "I cannot put up with this Cyrodiil lag anymore", "このシロディールのラグをもう我慢できません" },
	{ "Let us come up with a better strategy for the second boss", "2番目のボスのためにもっといい戦略を思いつきましょう" },
	{ "My stamina can barely keep up with this healing check", "私のスタミナはこの回復力チェックにかろうじてついていけます" },
	{ "Take it easy on the new tank, it is his first veteran trial", "新しいタンクに優しくしてください、それは彼の最初のベテラン試練です" },

	-- Cycle 327: Non-restrictive which & consequence
	{ "The boss skipped the shield phase, which means we get an easy clear", "ボスはシールドフェーズを飛ばしました、つまり簡単なクリアを手に入れます" },
	{ "Our off tank disconnected, which is why we wiped at five percent", "私たちのサブタンクは切断しました、だから5パーセントで全滅しました" },

	-- Cycle 328: Combat mechanics & phases
	{ "Do not waste ults during the immune phase, wait for shield phase to end", "無敵フェーズの間アルティメットを無駄にしないでください、終わるためにシールドフェーズを待ってください" },
	{ "This boss is a strict DPS check with a tight enrage timer", "このボスはきつい時間切れまでの制限時間で厳しい火力チェックです" },

	-- Cycle 329: Curated drops, sticker book & transmutation
	{ "Thanks to curated drops, I only need one more run to finish my sticker book", "キュレートドロップのおかげで、私はステッカーブックを終わらせるためにあと1つの周回だけが必要です" },
	{ "Reconstructing that weapon only costs twenty-five transmute crystals now", "今その武器を再構築するのは変性クリスタル×25だけかかります" },
	{ "I am running five medium armor and two light armor pieces for penetration", "貫通のために中装×5と軽装部位×2を使っています" },
	{ "I spent fifty undaunted keys and still did not get the monster shoulder", "アンドーンテッドの鍵×50を使って、まだモンスター肩装備を手に入れませんでした" },

	-- Cycle 330: Guild social & empathy chat
	{ "Long time no see! How have you been?", "久しぶり！元気にしていましたか？" },
	{ "Glad you are back, we missed you guys in raid!", "戻ってきてくれて嬉しいです、レイドでみんなを恋しく思いました！" },
	{ "What have you been up to lately?", "最近どうしていましたか？" },
	{ "Nothing much, just hanging out and farming daily writs", "特に何もないよ、ちょっと遊んでいて、毎日の依頼を周回しています" },
	{ "Cannot complain, finally finished my housing project", "悪くないですよ、ついに私のハウジングプロジェクトを終わらせました" },
}

for _, c in ipairs(CASES) do
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
end

-- Cycle 335: Ja -> En outgoing chat (Wave 30)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "最後のプルで本当にやり遂げましたね", "we actually pulled it off on the last pull!" },
	{ "シロディールのラグにもう我慢できません", "I can't put up with this Cyrodiil lag anymore" },
	{ "新しいタンクに優しくしてあげてください", "take it easy on the new tank" },
	{ "シールドフェーズを飛ばしました", "we skipped the shield phase" },
	{ "無敵フェーズ中はアルティメットを温存してください", "save ults during the immune phase" },
	{ "キュレートドロップのおかげでコンプしました", "finished my sticker book thanks to curated drops" },
	{ "再構築は変性クリスタル25個だけです", "reconstructing only costs 25 transmutes" },
	{ "中装5部位と軽装2部位を使っています", "running 5 medium and 2 light armor pieces" },
	{ "戻ってきてくれて嬉しいです", "glad you are back!" },
	{ "最近どうしていましたか？", "what have you been up to lately?" },
	{ "特に何もないよ、デイリー依頼をしています", "nothing much, just doing daily writs" },
	{ "まあまあ順調です、ハウジングが終わりました", "can't complain, finished my housing project" },
	{ "もっと良い戦略を考えましょう", "let's come up with a better strategy" },
	{ "レイドでみんなに会えなくて寂しかったです", "we missed you guys in raid!" },
}

for _, c in ipairs(JA_CASES) do
	local got = T.TranslateJaToEn(c[1])
	check(c[1], got, c[2])
end

print(string.format("wave34_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
