-- Wave 46 evaluation suite (Live PS5 Cyrodiil Feedback #2):
-- Real-world PS5 Cyrodiil zone chat screenshots (6 images):
--  1. "They heal more than I can dmg" -> verb "dmg" + "<cl1> more than <subj> can <V2>"
--  2. "He not a bad player plus he a Dk lol" -> copula drop + "plus" split/discourse + StripDiscourse in glued loop
--  3. "Never said he was" / "never tried for a cyro one" -> subject-dropped "Never <past>" (not negative imperative) + elliptical "was"
--  4. "come 2 ram pls" -> text-speak "2" -> "to" after motion verbs (never "破城槌×2")
--  5. "Big shoutout to whoever has the keeps walls 100%" / "Shoutout to whoever repaired the wall" -> "whoever <cl>"
--  6. "I usually do this when i log.. Ty" -> "<subj> log" verb (not noun "戦闘ログ")
--  7. "be there after nik" / "be right there" -> dropped-subject "I'll be there ..." (not imperative "あってください")
--  8. "Is Drip still at brin" -> "still" before locative prep = adverb "まだ" (never adj "静か")
--  9. "im at roe rss" -> "<keep> rss" = "<keep>の資源拠点" (place noun)
-- 10. "I have only battle ground healers, never tried for a cyro one" -> "battle ground" + "a <mode> one"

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

local CYRO_CASES = {
	{ "They heal more than I can dmg", "私はダメージを与えられる以上に彼らは回復します" },
	{ "He not a bad player plus he a Dk lol", "彼は悪いプレイヤーではありません、しかも、彼はドラゴンナイトです、(笑)" },
	{ "She not a bad healer plus she a warden", "彼女は悪いヒーラーではありません、しかも、彼女はワーデンです" },
	{ "Never said he was", "一度も彼がそうだったと言いませんでした" },
	{ "come 2 ram pls", "破城槌に来てください" },
	{ "go 2 chal", "チャルマン砦に行ってください" },
	{ "Big shoutout to whoever has the keeps walls 100%", "砦壁100%を持っている人に心から感謝します" },
	{ "Shoutout to whoever repaired the wall", "壁を修理した人に感謝します" },
	{ "I usually do this when i log.. Ty", "ログインするとき、普段これをします。ありがとう！" },
	{ "be there after nik", "ニケリ基地の後でそこに行きます" },
	{ "be right there", "すぐそこに行きます" },
	{ "Is Drip still at brin", "Dripはまだブリンドル砦にいますか" },
	{ "Is he still in cyro?", "彼はまだシロディールにいますか？" },
	{ "im at roe rss", "ローベック砦の資源拠点にいます" },
	{ "I have only battle ground healers, never tried for a cyro one", "バトルグラウンドヒーラーだけがいます、一度もシロディール用のものを狙いませんでした" },
}

T.SetCyrodiilPriority(true)
for _, c in ipairs(CYRO_CASES) do
	check(c[1], T.Translate(c[1]), c[2])
end
T.SetCyrodiilPriority(false)

-- Ja -> En outgoing chat (Wave 42)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "私が出せるダメージ以上に回復してきます", "they heal more than I can dmg" },
	{ "彼は悪いプレイヤーじゃないよ、しかもDKだし", "he not a bad player plus he a DK" },
	{ "彼がそうだとは一度も言っていません", "never said he was" },
	{ "破城槌に来てください", "come 2 ram pls" },
	{ "砦の壁を100%にしてくれた人に心から感謝します", "big shoutout to whoever has the keeps walls 100%" },
	{ "ログインするとき普段これをやっています、ありがとう", "I usually do this when I log, ty" },
	{ "ニケリ基地の後でそこに行きます", "be there after nik" },
	{ "すぐそこに行きます", "be right there" },
	{ "ローベック砦の資源拠点にいます", "im at roe rss" },
	{ "バトルグラウンド用ヒーラーしかいません、シロディール用はまだです", "I only have battle ground healers, never tried for a cyro one" },
}

for _, c in ipairs(JA_CASES) do
	check(c[1], T.TranslateJaToEn(c[1]), c[2])
end

print(string.format("wave46_live_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
