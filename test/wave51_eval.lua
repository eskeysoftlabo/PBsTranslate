-- Wave 51 evaluation suite (Blind-test hardening from 30 unseen sentences):
--  1. Embedded "anyone/anybody know if/whether <cl1> or <cl2>?"
--  2. "how long did it take <general NP> to <V>" (SyntaxGen.lua non-pronoun NP support)
--  3. "mid pull / mid combat / mid boss / mid execute / mid parse / mid cast" adverbs (prevents "mid" = "微妙")
--  4. "すぎます -> すぎる" hiragana ichidan rule in Conjugate.lua ToPlain (prevents "難しすぐ")
--  5. Active PvP "clap <enemy/faction>" -> "ボコボコにする" (Context.lua)
--  6. Subject-dropped "Never <past-participle>" ("never seen ...") -> inserts "have" for experiential perfect
--  7. "vet clear / normal clear / hm clear" noun phrases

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

local PVE_CASES = {
	{ "How long did it take your core team to clear vet Sunspire hard mode?", "あなたのコアチームにはベテランサンスパイアハードモードをクリアするのにどのくらいかかりましたか？" },
	{ "How long did it take the group to learn the mechanics?", "グループにはギミックを学ぶのにどのくらいかかりましたか？" },
	{ "Sorry my ping jumped to 999+ and I got booted mid pull!", "ごめんなさい、私のPingは999+に跳ね上がって、プル中に追い出されました！" },
	{ "It is not that the trial is too hard, it is just that we need more practice", "試練は難しすぎるというわけではありません、ただもっと練習が必要だというだけです" },
	{ "I cannot help but smile every time a new player gets their first vet clear", "新しいプレイヤーが彼らの最初のベテランクリアを手に入れるときはいつでも、思わず笑います" },
}

T.SetCyrodiilPriority(false)
for _, c in ipairs(PVE_CASES) do
	check(c[1], T.Translate(c[1]), c[2])
end

local CYRO_CASES = {
	{ "anyone know if fare is still lit or did yellow wipe?", "フェアユール砦はまだ攻撃されているか、それともドミニオンは全滅したか誰か知っていますか？" },
	{ "he not even running a mythic plus he still clapped three reds", "彼は神話アイテムすら使っていません、しかも、彼はまだパクト勢3人をボコボコにしました" },
	{ "never seen so many bombers at ash farm before", "以前アッシュ砦農場でたくさんのボマーをとても見たことがありません" },
}

T.SetCyrodiilPriority(true)
for _, c in ipairs(CYRO_CASES) do
	check("[CYRO] " .. c[1], T.Translate(c[1]), c[2])
end
T.SetCyrodiilPriority(false)

-- Ja -> En outgoing chat (Wave 47)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "フェアユールが攻撃中かドミニオンが全滅したか誰か知ってますか", "anyone know if fare is still lit or did yellow wipe?" },
	{ "コアチームでvSS HMをクリアするのにどのくらいかかりましたか", "how long did it take your core team to clear vSS HM?" },
	{ "ごめん、Ping999+でプル中に追い出されました！", "sorry my ping jumped to 999+ and I got booted mid pull!" },
	{ "試練が難しすぎるわけじゃない、もっと練習が必要なだけです", "it's not that the trial is too hard, we just need more practice" },
	{ "彼は神話アイテムなしでパクト勢3人をボコボコにしました", "he isn't even running a mythic and still clapped three reds" },
	{ "アッシュ農場でこんなに多くのボマーを見たのは初めてです", "never seen so many bombers at ash farm before" },
}

for _, c in ipairs(JA_CASES) do
	check(c[1], T.TranslateJaToEn(c[1]), c[2])
end

print(string.format("wave51_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
