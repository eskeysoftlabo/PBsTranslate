-- Wave 57 evaluation suite (1.9.2, fillers, vocatives, elliptical replies)
--  Wave 57 (1.9.2): opening fillers, a name for the listener at either end, and replies that leave the verb out.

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
	{ "wait u still on bro", "待って、まだオンラインですか、兄弟" },
	{ "yo anyone at chal rn", "よう、今誰かがチャルマン砦にいますか" },
	{ "ngl that was a clean bomb", "正直、それはきれいな爆撃でした" },
	{ "bruh they really just zerged us", "おいおい、彼らは本当にさっき私たちを数で押しました" },
	{ "nah im good thanks tho", "いいえ、大丈夫です、でもありがとう" },
	{ "honestly ad is cracked this campaign", "正直、アルドメリ・ドミニオンはこのキャンペーンでは強すぎです" },
	{ "dude your ult timing is perfect", "なあ、あなたのアルティメットタイミングは完璧です" },
	{ "sure thing boss", "もちろん、ボス" },
	{ "my bad guys i pulled the guards", "ごめん、みんな、NPC衛兵を釣りました" },
	{ "gg ad you got us", "いい戦いでした、アルドメリ・ドミニオン、やられました" },
	{ "oof that hurt", "うわ、痛かったです" },
	{ "true true", "確かに" },
	{ "already there", "もう着いています" },
	{ "i definitely did yesterday", "昨日絶対にそうしました" },
	{ "he sure did", "彼は確かにそうしました" },
	{ "she was earlier", "さっき彼女はそうでした" },
	{ "we will tomorrow", "明日そうします" },
	{ "smh they ran again", "やれやれ、彼らはまた逃げました" },
	{ "man i hate ball groups", "ああ、ボールグループが嫌いです" },
	{ "ok so who is crowning", "じゃあ、誰がクラウンをやっていますか" },
	{ "welp there goes our scroll", "やれやれ、私たちの星霜の書はなくなっています" },
	{ "facts", "その通り" },
	{ "thats cap", "それは嘘です" },
	{ "guys stack on crown", "みんな、グループリーダーに集合してください" },
	{ "my dude thanks for the heals", "なあ、回復ありがとう" },
	{ "cheers mate", "ありがとう、相棒" },
	{ "kk going in", "OK、突入します" },
	{ "u good", "大丈夫ですか" },
	{ "ah well we tried", "まあ仕方ないです、試しました" },
	{ "look who is back", "おかえりなさい" },
}

local NORMAL_CASES = {
	{ "i did", "そうしました" },
	{ "he is", "彼はそうです" },
	{ "we can", "そうできます" },
	{ "they have", "彼らはそうしました" },
	{ "yes i will", "はい、そうします" },
	{ "I finished it earlier", "早くそれを終わらせました" },
	{ "bash boss", "ボスを妨害してください" },
	{ "thanks for the heals", "回復ありがとう" },
	{ "you got us", "やられました" },
	{ "keep going", "そのまま続けてください" },
	{ "man down", "味方がやられました" },
	{ "if you get the bomb, leave the group", "もし爆撃をもらったら、グループを出てください" },
}

T.SetCyrodiilPriority(true)
for _, c in ipairs(CYRO_CASES) do check("[Cyro] " .. c[1], T.Translate(c[1]), c[2]) end
T.SetCyrodiilPriority(false)
for _, c in ipairs(NORMAL_CASES) do check(c[1], T.Translate(c[1]), c[2]) end

print(string.format("wave57_eval: %d passed, %d failed", passed, failed))
if failed > 0 then os.exit(1) end
