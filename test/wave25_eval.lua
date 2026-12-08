-- Wave 25 evaluation suite (Cycles 236-245 — Quarter-Century 25-Wave Milestone!):
--  236. Hedges & clarification ("long story short", "my point is that ...", "bottom line is that ...", "no offense", "if I am being honest", "all month")
--  237. Modal deduction & expectation ("must be lagging really bad" -> に違いありません, "should be back up by now" -> 復旧しているはずです, "penetration stat", "bound to enrage")
--  238. ESO Trials & Bosses ("Lucent Citadel", "Dreadsail Reef", "portal team", "fire breath", "twelve-man trials", "Maw of Lorkhaj", "Halls of Fabrication")
--  239. Character Progression, Armory & Cosmetics ("armory station", "attribute points", "Void Pathosis", "dye our armor", "gear durability")
--  240. Participial & prepositional gerund phrases ("without wiping once", "on top of the lag", "throwing Lua errors")
--  241-242. Add-on / UI / Performance troubleshooting ("view distance", "accessibility mode", "redo my keybinds")
--  245. Ja -> En outgoing chat (Wave 22)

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
	-- Cycle 236: Hedges & clarification
	{ "Long story short, we wiped at one percent because of lag", "要するに、1パーセントでラグのせいで全滅しました" },
	{ "My point is that we need better buff uptimes in execute", "言いたいのは処刑フェーズでもっといいバフ稼働率が必要だということです" },
	{ "Bottom line is that everyone needs to block the heavy attack", "要するに、みんなは重攻撃をブロックする必要があります" },
	{ "No offense, but your DPS is a bit low for veteran hard mode", "悪気はないのですが、あなたのDPSはベテランハードモードのために少し低いです" },
	{ "If I am being honest, that was our cleanest run all month", "正直に言うと、今月ずっとそれは私たちの一番きれいな周回でした" },

	-- Cycle 237: Modal deduction & expectation
	{ "He must be lagging really bad right now", "今すぐ彼は本当にひどくラグっているに違いありません" },
	{ "The server should be back up by now", "サーバーはもう今頃復旧しているはずです" },
	{ "That cannot be right, check your penetration stat again", "それは正しくないです、また貫通ステータスを確認してください" },
	{ "This boss is bound to enrage if we do not push faster", "もし私たちが速く押さなかったら、このボスはきっと発狂するはずです" },

	-- Cycle 238: ESO Trials & Bosses
	{ "Anyone running Lucent Citadel or Dreadsail Reef tonight?", "誰かが今夜ルーセント城塞かドレッドセイル礁を周回していますか？" },
	{ "We need a portal team for Cloudrest and Sunspire", "クラウドレストとサンスパイアのためにポータル担当が必要です" },
	{ "Rockgrove and Kyne's Aegis are my favorite twelve-man trials", "ロックグローブとカイネのイージスは私のお気に入りの12人用試練です" },
	{ "Watch out for the reef guardian portals on Taleria", "タレリアでリーフガーディアンポータルに気をつけてください" },
	{ "Maw of Lorkhaj and Halls of Fabrication still drop great skins", "モー・オブ・ローカジュとホール・オブ・ファブリケーションがまだすごいスキンを落とします" },

	-- Cycle 239: Character Progression, Armory & Cosmetics
	{ "Do not forget to save your armory build at the armory station", "武装台であなたの武器庫ビルドを保存するのを忘れないでください" },
	{ "You can respec your attribute points and skill points for free", "ステータスポイントとスキルポイントを無料でスキルを振り直せます" },
	{ "I just unlocked the Void Pathosis skin and a cool polymorph", "さっき虚無の病変スキンとかっこいい変身を解除しました" },
	{ "Let us meet at the outfit station to dye our armor", "外見変更台で私たちの防具を染色するために会いましょう" },

	-- Cycle 240: Participial & prepositional gerund phrases
	{ "We cleared the whole dungeon without wiping once", "一度全滅せずに全体のダンジョンをクリアしました" },
	{ "On top of the lag, my addons are throwing Lua errors", "ラグに加えて、私のアドオンはLuaエラーを出しています" },
	{ "Check your gear durability before entering the trial", "試練に入る前に装備の耐久度を確認してください" },

	-- Cycles 241-242: Add-on / UI / Performance troubleshooting
	{ "Lower your view distance and graphics settings to fix FPS drops", "FPS低下を直すために描画距離とグラフィック設定を下げてください" },
	{ "Turn off accessibility mode if your UI looks like console", "もしあなたのUIがコンソールに似ていたら、アクセシビリティモードを消してください" },
	{ "I need to redo my keybinds after switching to keyboard and mouse", "キーボードとマウスに切り替えた後にキーバインドをやり直す必要があります" },
}

for _, c in ipairs(CASES) do
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
end

-- Cycle 245: Ja -> En outgoing chat (Wave 22)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "要するにラグで全滅しました", "long story short, we wiped because of lag" },
	{ "悪気はないのですがDPSが少し低いです", "no offense, but your DPS is a bit low" },
	{ "もう今頃サーバーは復旧しているはずです", "the server should be back up by now" },
	{ "ポータル担当が必要です", "we need a portal team" },
	{ "カイトヒーラーは誰がやりますか？", "who is playing kite healer?" },
	{ "氷の檻と炎のブレスに気をつけてください", "watch for ice cage and fire breath" },
	{ "武装台でビルドを保存してください", "save your build at the armory station" },
	{ "外見変更台で防具を染色しましょう", "let's dye our armor at the outfit station" },
	{ "試練に入る前に装備の耐久度を確認してください", "check your gear durability before entering the trial" },
	{ "一度も全滅せずにクリアしました", "we cleared without wiping once" },
	{ "アドオンがLuaエラーを出しています", "my addons are throwing Lua errors" },
	{ "描画距離を下げるとFPSが改善します", "lowering view distance helps FPS" },
	{ "アクセシビリティモードをオフにしてください", "turn off accessibility mode" },
	{ "キーバインドをやり直す必要があります", "I need to redo my keybinds" },
}

for _, c in ipairs(JA_CASES) do
	local got = T.TranslateJaToEn(c[1])
	check(c[1], got, c[2])
end

print(string.format("wave25_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
