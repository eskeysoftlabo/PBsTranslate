-- Wave 41 evaluation suite (Cycles 396-405):
--  396. "how long did it take <person> to <V>" & "it took <person> <dur> to <V>" (SyntaxGen.lua person object support)
--  397. Casual chat reactions & slang ("hard pass on <NP>", "big oof", "feels bad man", "no sweat", "say less", "no cap", "my b", "deadass", "nvm")
--  398. Phrasal & social idioms ("down whenever", "hit me up", "give me a heads up", "count me in", "sign me up")
--  399. RNG & drop talk ("rough RNG", "zero drops", "RNG blessed me")
--  405. Ja -> En outgoing chat (Wave 37)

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
	-- Cycle 396: "take <person> <dur> to <V>" & "how long did it take <person> to <V>"
	{ "Out of curiosity, how long did it take you to farm that mythic?", "興味本位で、その神話アイテムを集めるのにどのくらいかかりましたか？" },
	{ "How long did it take them to get the trifecta?", "彼らにはトリフェクタを手に入れるのにどのくらいかかりましたか？" },
	{ "It took him three hours to clear it", "彼にはそれをクリアするのに3時間かかりました" },
	{ "How long does it take to clear vDSR on average?", "vDSRを平均してクリアするのにどのくらいかかりますか？" },

	-- Cycle 397: Casual chat reactions & slang
	{ "Hard pass on that dungeon, I hate the last boss", "そのダンジョンは絶対パスします、最終ボスが嫌いです" },
	{ "Say less, I am already porting to you", "分かった、もうあなたのところにテレポートしています" },
	{ "No cap, that was the smoothest run all week", "嘘じゃないよ、それは一週間ずっと一番滑らかな周回でした" },
	{ "Big oof, we wiped at 1 percent!", "うわ、痛すぎる、1パーセントで全滅しました！" },
	{ "My b, I forgot to slot taunt on my back bar", "私のミスです、裏バーで挑発をセットするのを忘れました" },
	{ "Feels bad man, we were so close to the no death", "それはつらいですね、私たちはノーデスにとても近かったです" },
	{ "No sweat, happens to the best of us", "お安い御用です、誰にでもあることですよ" },
	{ "Deadass thought we were gonna wipe there", "ガチで、私たちがそこで全滅するつもりだったと思いました" },
	{ "Nvm, I found it in my bank!", "やっぱりいいです、銀行でそれを見つけました！" },

	-- Cycle 398: Phrasal & social idioms
	{ "Count me in for tonight, sign me up as healer!", "今夜に私も入れてください、ヒーラーとして私を登録してください！" },
	{ "I am down whenever, just hit me up when you are ready", "いつでも大丈夫です、準備できるとき、ちょっと私に連絡してください" },
	{ "Just give me a heads up five minutes before we start", "私たちが始める前に、ちょっと5分間私に事前に知らせてください" },
}

for _, c in ipairs(CASES) do
	check(c[1], T.Translate(c[1]), c[2])
end

-- Cycle 405: Ja -> En outgoing chat (Wave 37)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "トリフェクタを取るのにどのくらいかかりましたか", "how long did it take you to get the trifecta?" },
	{ "今夜私も入れてください、ヒーラーで登録お願いします", "count me in for tonight, sign me up as healer!" },
	{ "そのダンジョンは絶対パスです、最終ボスが嫌いです", "hard pass on that dungeon, I hate the last boss" },
	{ "うわ痛すぎる、1パーセントで全滅しました！", "big oof, we wiped at 1 percent!" },
	{ "それはつらいですね、ノーデスまであと少しだったのに", "feels bad man, we were so close to the no death" },
	{ "いつでも大丈夫です、準備できたら連絡してください", "I'm down whenever, just hit me up when you're ready" },
	{ "開始5分前にちょっと事前に知らせてください", "just give me a heads up five minutes before we start" },
	{ "お安い御用です、誰にでもあることですよ", "no sweat, happens to the best of us" },
	{ "今夜は運が渋いです、10周してもドロップなしです", "rough RNG tonight, zero drops after ten runs" },
	{ "やっぱりいいです、銀行で見つかりました！", "nvm, I found it in my bank!" },
}

for _, c in ipairs(JA_CASES) do
	check(c[1], T.TranslateJaToEn(c[1]), c[2])
end

print(string.format("wave41_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
