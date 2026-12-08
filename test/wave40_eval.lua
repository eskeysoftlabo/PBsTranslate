-- Wave 40 evaluation suite (Cycles 386-395 — 40-Wave / 400-Cycle Milestone!):
--  386. Cross-domain stress fixes ("ping jumped to 999+", "got booted to the login screen", "hit 120k", "recharge your weapons")
--  387. Precision percentage & hortative join ("right at 5 percent", "Let us take a five minute break so ..." -> "ましょう、そうすれば")
--  388. Everyday & raid idioms ("out of curiosity", "best case scenario", "willing to tip", "no worries at all", "long story short")
--  389. Cyrodiil live stress check ("blue taking chal mine", "emp flip incoming", "watch out for bombers on the flag", "gg blues")
--  395. Ja -> En outgoing chat (Wave 36)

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
	-- Cycle 386: Cross-domain stress fixes
	{ "My ping jumped to 999+ and I got booted to the login screen", "私のPingは999+に跳ね上がって、ログイン画面に追い出されました" },
	{ "Do not forget to eat your food buff and recharge your weapons", "あなたの料理バフを食べるのを忘れないでください、武器をチャージしてください" },
	{ "I finally hit 120k on the 21m trial dummy!", "ついに21m試練用ダミーで120kを出しました！" },
	{ "Servers go down for maintenance in 15 minutes, wrap up your dungeons", "サーバーが15分後にメンテナンスのためダウンします、ダンジョンを切り上げてください" },

	-- Cycle 387: Precision percentage & hortative join
	{ "Long story short, the tank disconnected right at 5 percent", "要するに、タンクはちょうど5パーセントで切断しました" },
	{ "Let us take a five minute break so everyone can grab water and repair", "5分の休憩を取りましょう、そうすればみんなは水を取ってこられます、修理できます" },

	-- Cycle 388: Everyday & raid idioms
	{ "Anyone running dolmens in Alikir? x", "誰かがアリクルでドルメンを周回していますか？グループを探しています" },
	{ "Sorry for the late reply, I was in the middle of a boss fight", "遅い返信のことでごめんなさい、ボス戦の最中でした" },
	{ "No worries at all, we all started somewhere", "全然気にしないでください、私たちはみんなどこかで始めました" },
	{ "Out of curiosity, how long did it take you to farm that mythic?", "興味本位で、その神話アイテムを集めるのにどのくらいかかりましたか？" },
	{ "Best case scenario we clear in two pulls", "最良のシナリオでは、プル×2でクリアします" },
	{ "Looking for a werewolf bite at the Riften shrine, willing to tip", "リフテンでウェアウルフの噛みつきに祠を探しています、チップ払います" },
	{ "Not gonna lie, I completely forgot to swap my setup back from PvP", "正直に言うと、完全にPvPから私の構成を元に戻すのを忘れました" },
}

T.SetCyrodiilPriority(false)
for _, c in ipairs(PVE_CASES) do
	check(c[1], T.Translate(c[1]), c[2])
end

-- Cycle 389: Cyrodiil live stress check
local CYRO_CASES = {
	{ "blue taking chal mine, need backup at chal asap", "カバナント勢がチャルマン砦鉱山を制圧しています、チャルマン砦で控えメンバーが必要です、至急" },
	{ "emp flip incoming at emp keep, all yellow port to bleakers", "皇帝砦に皇帝交代インカミング、すべてのドミニオンは侵入者の基地にポートします" },
	{ "outer wall at 30 percent, set up more ballistas on the hill", "30パーセントに外壁、丘でもっとバリスタを準備してください" },
	{ "watch out for bombers on the flag, spread out!", "旗でボマーに気をつけてください、散開して！" },
	{ "gg blues, that keep defense was insane", "いい戦いでした、カバナント勢、その砦防衛は正気じゃなかったです" },
}

T.SetCyrodiilPriority(true)
for _, c in ipairs(CYRO_CASES) do
	check("[CYRO] " .. c[1], T.Translate(c[1]), c[2])
end
T.SetCyrodiilPriority(false)

-- Cycle 395: Ja -> En outgoing chat (Wave 36)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "Pingが999+に跳ね上がってログイン画面に追い出されました", "my ping jumped to 999+ and I got booted to the login screen" },
	{ "5分休憩を取りましょう、そうすれば水を取ったり修理できます", "let's take a five minute break so everyone can grab water and repair" },
	{ "料理バフを食べて武器をチャージするのを忘れないでください", "don't forget to eat your food buff and recharge your weapons" },
	{ "ついに21m試練用ダミーで120kを出しました！", "I finally hit 120k on the 21m trial dummy!" },
	{ "要するに、ちょうど5パーセントでタンクが切断されました", "long story short, the tank disconnected right at 5 percent" },
	{ "興味本位ですが、その神話アイテムにどのくらいかかりましたか", "out of curiosity, how long did it take you to farm that mythic?" },
	{ "最良なら2プルでクリア、最悪でも別の日に練習しましょう", "best case scenario we clear in two pulls, worst case we prog another night" },
	{ "ウェアウルフの噛みつきを探しています、チップ払います", "looking for a werewolf bite, willing to tip" },
	{ "皇帝砦で皇帝交代が来ています、ドミニオン全員集合", "emp flip incoming at emp keep, all yellow regroup" },
	{ "旗のボマーに気をつけて、散開して！", "watch out for bombers on the flag, spread out!" },
}

for _, c in ipairs(JA_CASES) do
	check(c[1], T.TranslateJaToEn(c[1]), c[2])
end

print(string.format("wave40_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
