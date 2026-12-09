-- Wave 28 evaluation suite (Cycles 266-275):
--  266. Aspectual & chained verbs ("tends to tunnel vision", "turned out to be", "refused to move", "do not hesitate to whisper")
--  267. Instantaneous & sequential transitions ("the moment the boss jumps", "meanwhile", "at the same time")
--  268. Crown Exchange & Trading Cities ("gold to crown ratio", "trusted middleman", "crown exchange", "Mournhold", "Vivec City", "ignore list")
--  269. Guild Social Events & Fashion ("fashion contest", "raffle night", "world boss train", "skyshard hunt", "outfit slot", "body markings", "Alikir dolmen train")
--  270. Intensifiers & softenings ("by far", "for the most part", "pretty much", "without a doubt")
--  271-272. Directional Raid Callouts ("Group one takes the left side and group two takes the right side", "soak the meteor", "hold your position")
--  275. Ja -> En outgoing chat (Wave 25)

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
	-- Cycle 266: Aspectual & chained verbs
	{ "He tends to tunnel vision during the execute phase", "彼は低体力時のとどめフェーズの間視野が狭くなる傾向があります" },
	{ "The boss refused to move out of the fire", "ボスは火から動くのを断りました" },
	{ "Do not hesitate to whisper me if you have any questions", "もし質問を持っていたら、私をささやくのをためらわないでください" },

	-- Cycle 267: Instantaneous & sequential transitions
	{ "The moment the boss jumps, dodge roll away from the group", "ボスはジャンプする瞬間に、グループから離れて回避してください" },
	{ "Meanwhile, the off tank should grab the adds on the left side", "その間に、サブタンクは左側で雑魚を掴むべきです" },
	{ "At the same time, healers need to cleanse the debuff", "同時に、ヒーラーがデバフを浄化する必要があります" },

	-- Cycle 268: Crown Exchange & Trading Cities
	{ "What is the current gold to crown ratio on PC NA?", "現在のゴールドとクラウンの交換レートはPC北米サーバーで何ですか？" },
	{ "Always use a trusted middleman for crown exchange so you do not get scammed", "騙されていないように、いつもクラウン取引のために信頼できる仲介人を使ってください" },
	{ "We won a prime spot guild trader in Mournhold and Vivec City this week!", "今週モーンホールドとヴィベク・シティで最も重要な枠ギルドトレーダーに勝ちました！" },
	{ "Put that scammer on your ignore list and report them", "あなたの無視リストにその詐欺師を置いてください、彼らを通報してください" },

	-- Cycle 269: Guild Social Events & Fashion
	{ "Our guild is hosting a fashion contest and raffle night on Saturday", "私たちのギルドは土曜日にファッションコンテストと抽選会ナイトを主催しています" },
	{ "Anyone joining the world boss train or skyshard hunt in Craglorn?", "誰かがクラグローンでワールドボス周回ツアーかスカイシャード探しに参加していますか？" },
	{ "I bought an extra outfit slot and some cool body markings", "余分外見枠とかっこいいボディマーキングを買いました" },

	-- Cycle 270: Intensifiers & softenings
	{ "This trial is by far the hardest one in the game", "この試練は断トツでゲームの一番難しいものです" },
	{ "For the most part, our pulls have been super consistent", "おおむね、私たちのプルはとても一貫していました" },
	{ "We are pretty much ready to start the score push", "私たちはほぼスコアランを始める準備ができています" },
	{ "Without a doubt, that was the cleanest execute I have ever seen", "疑いなしで、それは今までで一番きれいな処刑フェーズでした" },

	-- Cycles 271-272: Directional Raid Callouts
	{ "Group one takes the left side and group two takes the right side", "グループ1は左側を担当して、グループ2は右側を担当します" },
	{ "Soak the meteor together to share the damage", "ダメージを共有するためにメテオを一緒に受け止めてください" },
	{ "Hold your position and do not cross the beam", "その場を維持してください、光線を渡らないでください" },
}

for _, c in ipairs(CASES) do
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
end

-- Cycle 275: Ja -> En outgoing chat (Wave 25)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "ボスがジャンプした瞬間に回避してください", "the moment the boss jumps, dodge roll" },
	{ "現在のクラウン交換レートはいくらですか？", "what is the current gold to crown ratio?" },
	{ "信頼できる仲介人を使ってください", "always use a trusted middleman" },
	{ "モーンホールドでギルドトレーダーを取りました", "we won a guild trader in Mournhold" },
	{ "詐欺師を無視リストに入れて通報してください", "ignore and report that scammer" },
	{ "土曜日にファッションコンテストを開催します", "hosting a fashion contest on Saturday" },
	{ "アリクルのドルメン周回に参加しませんか？", "anyone joining the Alikir dolmen train?" },
	{ "この試練は断トツで一番難しいです", "this trial is by far the hardest" },
	{ "スコアランの準備はほぼできています", "we are pretty much ready for the score push" },
	{ "グループ1は左側、グループ2は右側です", "group 1 takes left side, group 2 takes right side" },
	{ "メテオを一緒に受け止めてください", "soak the meteor together" },
	{ "その場を維持して光線を渡らないでください", "hold your position and don't cross the beam" },
	{ "質問があれば遠慮なくささやいてください", "don't hesitate to whisper me if you have questions" },
	{ "サブタンクは左側の雑魚を取ってください", "off tank grab the adds on the left side" },
}

for _, c in ipairs(JA_CASES) do
	local got = T.TranslateJaToEn(c[1])
	check(c[1], got, c[2])
end

print(string.format("wave28_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
