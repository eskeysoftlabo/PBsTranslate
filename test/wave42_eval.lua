-- Wave 42 evaluation suite (Cycles 406-415):
--  406. Trial spatial splits & bridges ("left bridge", "right bridge", "bridge phase", "meet middle", "upstairs group")
--  407. Kite & role assignments ("front kite", "back kite", "main tank takes the front kite")
--  408. Trial mechanics ("tomb mechanic", "heal <NP> to full", "align the mirrors", "whirlpool", "swap sides", "lightning chain", "finish the mini")
--  415. Ja -> En outgoing chat (Wave 38)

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
	-- Cycle 406: Spatial splits & bridges
	{ "Portal team get ready, portal spawns in 10 seconds!", "ポータル担当は準備します、ポータルは10秒後に湧きます！" },
	{ "Upstairs group, watch out for the mini boss cleave", "上の階グループ、中ボス範囲巻き込み攻撃に気をつけてください" },
	{ "Split group into left bridge and right bridge", "左の橋と右の橋にグループを分けてください" },
	{ "Meet middle after the bridge phase for warhorn", "橋フェーズの後で角笛のために中央に集合してください" },

	-- Cycle 407: Kite & role assignments
	{ "Main tank takes the front kite, off tank takes the back kite", "メインタンクは前方カイトを担当します、サブタンクは後方カイトを担当します" },

	-- Cycle 408: Trial mechanics
	{ "Watch the tomb mechanic, heal the person inside the ice tomb to full", "氷の墓ギミックを見てください、氷の墓の中で人を全回復させてください" },
	{ "Align the mirrors before the beam hits the center", "光線が中央を叩く前に、鏡を揃えてください" },
	{ "Focus the orbs before they reach the boss!", "彼らがボスに届く前に、オーブに集中してください！" },
	{ "Kill the sharks and stay out of the whirlpool", "サメを倒してください、渦潮から離れてください" },
	{ "Swap sides when the boss teleports across the room", "ボスが部屋の向こうにテレポートするとき、左右を入れ替えてください" },
	{ "Portal is clear, coming back upstairs now!", "ポータルはクリアです、今上の階へ戻ってきています！" },
	{ "Do not push boss yet, finish the mini first", "まだボスを押さないでください、先に中ボスを終わらせてください" },
	{ "Watch out for the lightning chain, spread five meters apart", "雷の連鎖に気をつけてください、散開、5メートル離れて" },
	{ "Clean portal phase, now burn the boss to execute!", "きれいなポータルフェーズ、今処刑フェーズにボスに火力を集中してください！" },
}

for _, c in ipairs(CASES) do
	check(c[1], T.Translate(c[1]), c[2])
end

-- Cycle 415: Ja -> En outgoing chat (Wave 38)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "ポータル担当は準備して、あと10秒でポータルが湧きます", "portal team get ready, portal spawns in 10 seconds!" },
	{ "グループを左の橋と右の橋に分けてください", "split group into left bridge and right bridge" },
	{ "橋フェーズが終わったら角笛のために中央に集合して", "meet middle after the bridge phase for warhorn" },
	{ "メインタンクが前方カイト、サブタンクが後方カイト担当です", "main tank takes front kite, off tank takes back kite" },
	{ "氷の墓の中の人を全回復させてください", "heal the person inside the ice tomb to full" },
	{ "光線が中央に届く前に鏡を揃えてください", "align the mirrors before the beam hits the center" },
	{ "サメを倒して渦潮から離れてください", "kill the sharks and stay out of the whirlpool" },
	{ "ボスが反対側にテレポートしたら左右を入れ替えて", "swap sides when the boss teleports across the room" },
	{ "ポータル終わりました、今上の階に戻っています", "portal is clear, coming back upstairs now!" },
	{ "まだボスを削りすぎないで、先に中ボスを倒してください", "don't push boss yet, finish the mini first" },
}

for _, c in ipairs(JA_CASES) do
	check(c[1], T.TranslateJaToEn(c[1]), c[2])
end

print(string.format("wave42_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
