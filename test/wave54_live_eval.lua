-- Wave 54 evaluation suite (Live PS5 Cyrodiil Feedback #4):
-- Real-world PS5 Cyrodiil zone chat screenshots (5 images, 15 utterances):
--  1. "you sound tired. rest now warrior" -> linking "sound <pred>" + trailing vocative "warrior"
--  2. "Well ad losing their strongest soldier" -> leading discourse "Well" ("まあ") + copula drop
--  3. "Bedtime" -> "寝る時間"
--  4. "Look on the bright side. When they fix that staching glitch thing, we'll be seasoned glass nuke killers :)"
--  5. "you're not the strongest bc you had to cheat you're a weak person" -> Conjugate.lua ToPlain "なければなりませんでした" -> "なければならなかった"
--  6. "If im banned and its my last time talkin to u ggs n luv yall" -> "-in" g-dropping + last time + godan "-su" ToPlain ("話す")
--  7. "Oooooo got me there" -> elongated "ooo+" -> "oh" + "got me there"
--  8. "Good one bro" / "O7 dawg" / "07 dawg"
--  9. "What is up with silver shards?" / "It was over 33k" / "Its not silver shards, its the player"
-- 10. "Exploiting" / "Infinite weapon dmg stack"

dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/engine.lua")
local T = LoadEngine()
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")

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

local CYRO_CASES = {
	{ "you sound tired. rest now warrior", "疲れているようですね。今休んでください、戦士よ" },
	{ "Well ad losing their strongest soldier", "まあ、アルドメリ・ドミニオンは彼らの一番強い兵士を失っています" },
	{ "Bedtime", "寝る時間" },
	{ "Look on the bright side. When they fix that staching glitch thing, we'll be seasoned glass nuke killers :)", "良い面を見ましょう。彼らがその重ねがけ不具合を直すとき、私たちは熟練のガラス超火力キラーです" },
	{ "you're not the strongest bc you had to cheat you're a weak person", "ずるをしなければならなかったので、一番強くないです、弱い人です" },
	{ "If im banned and its my last time talkin to u ggs n luv yall", "もしBANされて、あなたと話すのが最後なら、お疲れさまでした、大好き、みんな" },
	{ "Oooooo got me there", "おお、一本取られましたね" },
	{ "Good one bro", "うまいね、兄弟" },
	{ "O7 dawg", "敬礼、相棒" },
	{ "07 dawg", "敬礼、相棒" },
	{ "What is up with silver shards?", "銀の矢はどうなっているんですか？" },
	{ "It was over 33k", "それは33k超えでした" },
	{ "Its not silver shards, its the player", "それは銀の矢ではありません、それはプレイヤーです" },
	{ "Exploiting", "バグ悪用しています" },
	{ "Infinite weapon dmg stack", "無限の武器ダメージスタック" },
}

T.SetCyrodiilPriority(true)
for _, c in ipairs(CYRO_CASES) do
	check(c[1], T.Translate(c[1]), c[2])
end
T.SetCyrodiilPriority(false)

-- Regression guards
local GUARD_CASES = {
	{ "well done", "よくやった" },
	{ "well played", "ナイスプレイ" },
	{ "On the bright side, we finally learned the third boss mechanics", "良い面を見ると、ついに3番目のボスギミックを学びました" },
	{ "I had to leave because I was late", "遅かったので、出なければなりませんでした" },
}
for _, c in ipairs(GUARD_CASES) do
	check("[guard] " .. c[1], T.Translate(c[1]), c[2])
end

-- JaToEn Wave 50 spot-checks
local JA_CASES = {
	{ "疲れているようですね", "you sound tired" },
	{ "良い面を見ましょう", "look on the bright side" },
	{ "一本取られましたね", "got me there" },
	{ "うまいね、兄弟", "good one bro" },
	{ "敬礼、相棒", "o7 dawg" },
	{ "銀の矢はどうなっているんですか", "what is up with silver shards?" },
}
for _, c in ipairs(JA_CASES) do
	check("[JaToEn] " .. c[1], T.TranslateJaToEn(c[1]), c[2])
end

print(string.format("wave54_live_eval: %d passed, %d failed", passed, failed))
if failed > 0 then os.exit(1) end
