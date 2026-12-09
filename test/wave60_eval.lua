-- Wave 60 evaluation suite (1.9.2, Japanese verb forms)
--  Wave 60 (1.9.2): Japanese verb forms -- had to / did not have to / used to / supposed to, conditionals, when + たら,
--  could/might/must have, and verbs whose Cyrodiil sense changes the conjugation (lose 負ける, run 逃げる, burn 一気に削る).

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
	{ "we had to retreat", "撤退しなければなりませんでした" },
	{ "we didnt have to use siege", "攻城兵器を使わなくてもよかったです" },
	{ "i had to swap to my tank build", "タンクビルドに切り替えなければなりませんでした" },
	{ "we used to hold chal every night", "以前は毎晩チャルマン砦を守っていました" },
	{ "i used to play nb", "以前はナイトブレードをプレイしていました" },
	{ "i didnt use to pvp", "以前はPvPをプレイしませんでした" },
	{ "they are supposed to defend the keep", "彼らは砦を防衛することになっています" },
	{ "we were supposed to push ale", "アレッシア砦を攻めるはずでした" },
	{ "if we lose the bridge we lose the keep", "もし橋を失ったら、砦を失います" },
	{ "if you pass the gate we lose", "もしあなたが門を通ったら、負けます" },
	{ "if they cast negate run", "もし彼らがネゲートを唱えたら、逃げてください" },
	{ "if he dies again im leaving", "もし彼がまた死んだら、出ます" },
	{ "when we take the keep we go to ale", "砦を取ったら、アレッシア砦に行きます" },
	{ "if you cant hold it just leave", "もしそれを守れなかったら、とりあえず出てください" },
	{ "start pushing when the wall drops", "壁が落ちたら、攻め始めてください" },
	{ "you could have told me", "私に教えてくれてもよかったのに" },
	{ "i could have died", "死んでいたかもしれません" },
	{ "they must have left", "彼らは出たに違いありません" },
	{ "he might have logged", "彼はログアウトしたかもしれません" },
	{ "remember to slot purge", "忘れずに浄化をセットしてください" },
	{ "let us know if you need heals", "もしあなたに回復が必要だったら、私たちに教えてください" },
	{ "pass the scroll to me", "私に星霜の書を渡してください" },
	{ "burn the healer first", "先にヒーラーを一気に削ってください" },
	{ "we lost because nobody healed", "誰も回復しなかったので、負けました" },
	{ "were taking keeps faster than them", "彼らより砦を速く取っています" },
	{ "we have been losing all night", "一晩中負けています" },
	{ "we want to keep the scroll", "星霜の書を守りたいです" },
	{ "i need to talk to the lead", "リーダーと話す必要があります" },
	{ "we tried to cross the bridge", "橋を渡ってみました" },
	{ "he started to cast meteor", "彼はメテオを唱え始めました" },
}

local NORMAL_CASES = {
	{ "you dont have to come", "来なくてもいいです" },
	{ "when i log in i usually do this", "ログインするとき、普段これをします" },
	{ "let us go", "行きましょう" },
	{ "tell me when", "教えてください" },
	{ "i played this game a lot", "このゲームをたくさんプレイしました" },
	{ "we still havent gotten the lead from the final boss", "まだ最終ボスから手がかりを手に入れていません" },
	{ "if you keep farming you will get a lead eventually", "もし周回し続けたら、結局手がかりを手に入れます" },
}

T.SetCyrodiilPriority(true)
for _, c in ipairs(CYRO_CASES) do check("[Cyro] " .. c[1], T.Translate(c[1]), c[2]) end
T.SetCyrodiilPriority(false)
for _, c in ipairs(NORMAL_CASES) do check(c[1], T.Translate(c[1]), c[2]) end

print(string.format("wave60_eval: %d passed, %d failed", passed, failed))
if failed > 0 then os.exit(1) end
