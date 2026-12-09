-- Wave 59 evaluation suite (1.9.2, number slang, dropped g, @, group finder)
--  Wave 59 (1.9.2): number slang (2 = to/too, 4 = for, c = see, w8), a dropped g (comin, pushin), @ for "at", NvM and group-finder lines.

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
	{ "im comin 2 u", "あなたのところに向かっています" },
	{ "we pushin glade @ 5", "5時にグレイドミスト砦を攻めます" },
	{ "whos tankin vma 2nite", "今夜誰がvMAのタンクをしますか" },
	{ "need 2 more 4 pvp grp", "PvPグループにあと2人が必要です" },
	{ "gonna b there in 5", "5分後にそこにいます" },
	{ "c u at chal", "チャルマン砦でまた会いましょう" },
	{ "r u comin or not", "来ていますか、来ていませんか" },
	{ "k ill w8 at the wayshrine", "OK、ウェイシュラインで待ちます" },
	{ "plz rez me @ the bridge", "橋で私を蘇生してください" },
	{ "ty 4 the res", "蘇生ありがとう" },
	{ "thx 4 the carry", "キャリーありがとう" },
	{ "gimme a sec 2 repair", "ちょっと待ってください、修理します" },
	{ "wanna 2v2 @ the bridge", "橋で2対2で戦いたいです" },
	{ "1v1 me bro", "私と1対1で戦ってください、兄弟" },
	{ "2 many ppl at roe", "ローベック砦の人々が多すぎます" },
	{ "3 ppl on the flag", "旗に3人" },
	{ "he got like 40k hp", "彼は約40kHPを持っています" },
	{ "we got 20+ on ale", "アレッシア砦に20人以上がいます" },
	{ "its like 2 v 20 out here", "こっちは2対20です" },
	{ "lol i just 1 shot him", "(笑)、さっき彼を一撃で倒しました" },
	{ "i got 3 kills in 1 bomb", "3キルを1回の爆撃で獲得しました" },
	{ "any1 selling repair kits", "誰かが修理キットを売っていますか" },
	{ "sellin pots 1k each", "ポーションを各1k売っています" },
	{ "stop runnin away lol", "逃げないでください、(笑)" },
}

local NORMAL_CASES = {
	{ "lf tank 4 vet dungeon", "ベテランダンジョンのためにタンクを探しています" },
	{ "lf1m dps for vss farm", "あと1人募集、vSS周回用のDPS" },
	{ "im 2 lazy 2 farm", "怠け者すぎて周回できません" },
	{ "u still need a tank", "まだタンクが必要ですか" },
	{ "can u port me 2 the dungeon", "ダンジョンに私をテレポートしてもらえますか" },
	{ "cant c the boss", "ボスを見られません" },
	{ "idk wat 2 do here", "何をここでするべきか分かりません" },
	{ "joinin now", "今参加しています" },
	{ "2 more pulls then im done", "あと2回のプル、それで終わりです" },
	{ "need 2 repair kits", "修理キット×2が必要です" },
	{ "me 2", "私も" },
	{ "l8er", "また後で" },
	{ "top 2 dps", "上位2人のDPS" },
	{ "less than 5 people signed up for the raid", "5人未満がレイドのために登録しました" },
	{ "my game froze for like 3 seconds", "私のゲームは3秒間フリーズしました" },
}

T.SetCyrodiilPriority(true)
for _, c in ipairs(CYRO_CASES) do check("[Cyro] " .. c[1], T.Translate(c[1]), c[2]) end
T.SetCyrodiilPriority(false)
for _, c in ipairs(NORMAL_CASES) do check(c[1], T.Translate(c[1]), c[2]) end

print(string.format("wave59_eval: %d passed, %d failed", passed, failed))
if failed > 0 then os.exit(1) end
