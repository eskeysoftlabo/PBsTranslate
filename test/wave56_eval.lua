-- Wave 56 evaluation suite (1.9.2, PS5-style Cyrodiil chat)
--  Wave 56 (1.9.2): PS5-style Cyrodiil zone chat with dropped subjects / be / do and unpunctuated run-ons.
--  Also: Cyrodiil verbs ("take", "lose", "camp", "flip") no longer keep a sentence of 4+ words away from the
--  structural reader; whole/full in noun phrases; got wiped / getting desynced are not passives in Japanese.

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
	{ "dc stacking on chal again", "ダガーフォール・カバナントはまたチャルマン砦に固まっています" },
	{ "they not even fighting just hiding in the tower", "彼らは戦ってすらいません、ただ塔で隠れているだけです" },
	{ "he not that good just running proc sets", "彼はそれほどよくないです、ただ条件で効果が発動するセットを使っているだけです" },
	{ "we holding glade but need more ppl", "私たちはグレイドミスト砦を守っていますが、もっと人々が必要です" },
	{ "ep pushing aleswell rn need help", "今エボンハート・パクトはアレスウェル砦を攻めています、助けが必要です" },
	{ "keep flipped cuz nobody defending", "誰も防衛していませんから、砦は奪われました" },
	{ "chal flipped again", "チャルマン砦はまた奪われました" },
	{ "By the time we got there the keep had already flipped", "私たちがそこに着いた頃には、砦はもう奪われました" },
	{ "blue rams on north gate", "北の門にカバナントの破城槌" },
	{ "rams on the inner door", "内門に破城槌" },
	{ "yall need to stop chasing that nb", "みんな、そのナイトブレードを追いかけることを止める必要があります" },
	{ "our raid got wiped at the milegate cuz nobody listened", "誰も聞かなかったので、私たちのレイドはマイルゲートで全滅しました" },
	{ "no one on siege", "誰も攻城兵器についていません" },
	{ "need more siege on the back wall", "裏の壁でもっと攻城兵器が必要です" },
	{ "pug group running around imperial city sewers", "野良グループはインペリアルシティ下水道を走り回っています" },
	{ "ad bots farming the outposts", "アルドメリ・ドミニオンのボットが前哨基地を周回しています" },
	{ "she running a full tank build lmao", "彼女はフルタンクビルドを使っています、(爆笑)" },
	{ "that group is running stam dk meta", "そのグループはスタミナドラゴンナイトメタを使っています" },
	{ "they keep spamming caltrops on the flag", "彼らは旗でまきびしを連発し続けます" },
	{ "stop porting to keeps under attack", "攻撃を受けている砦にポートしないでください" },
	{ "cant transit to bruma its under attack", "ブルーマの街に移動できません、それは攻撃を受けています" },
	{ "we lost chal because no one repaired the walls", "誰も壁を修理しなかったので、チャルマン砦を失いました" },
	{ "who leading the raid tonight", "今夜誰がレイドを率いますか" },
	{ "whos got the emp", "誰が皇帝を持っていますか" },
	{ "anyone know when the camp ends", "誰か、キャンペーンがいつ終わるか知っていますか" },
	{ "ic is dead tonight", "今夜インペリアルシティはガラガラです" },
	{ "the lag is insane rn", "今ラグはやばいです" },
	{ "server is dying", "サーバーは死にかけています" },
	{ "im getting desynced every fight", "戦闘のたびに同期ズレしています" },
	{ "the ball group just rolled our whole raid", "ボールグループはさっき私たちのレイド全体を蹂躙しました" },
	{ "take the resource first then the keep", "先に資源を取ってください、それから、砦を取ってください" },
	{ "that nb been camping the bridge all night", "そのナイトブレードは橋に一晩中張り付いています" },
	{ "he stream sniping lol", "彼は配信を見て狙っています、(笑)" },
	{ "pc players never deal with this lag", "PCプレイヤーが決してこのラグに対処しません" },
	{ "emp flip incoming at emp keep, all yellow port to bleakers", "皇帝砦に皇帝交代インカミング、すべてのドミニオンは侵入者の基地にポートします" },
	{ "Hold the inner keep for the defensive tick, do not leave yet!", "防衛側APティックのために砦の内門を守ってください、まだ出ないでください！" },
}

local NORMAL_CASES = {
	{ "who has the emp", "誰が皇帝を持っていますか" },
	{ "who is coming tonight", "今夜誰が来ますか" },
	{ "they are just hiding", "彼らはただ隠れているだけです" },
	{ "he is just leaving now", "今彼はちょうど出ています" },
	{ "he did not even try", "彼は試しさえしませんでした" },
	{ "I am not even playing", "遊んですらいません" },
	{ "my bag is full", "私のバッグはいっぱいです" },
	{ "the whole group died", "グループ全体は死にました" },
	{ "the tank is dying", "タンクは死にかけています" },
	{ "i never said that", "一度もそれを言いませんでした" },
	{ "keep it up", "その調子で頑張って" },
	{ "keep farming", "周回し続けてください" },
	{ "sec grabbing food", "ちょっと待って、料理を取ってきています" },
	{ "my game keeps stuttering", "私のゲームはカクつき続けます" },
	{ "any ball groups running rn?", "今すぐ周回しているボールグループはいますか？" },
	{ "you guys need to stop chasing that nb", "みんなはそのナイトブレードを追いかけることを止める必要があります" },
	{ "the boss is dead", "ボスは死んでいます" },
	{ "we got wiped by the zerg", "大集団に全滅しました" },
}

T.SetCyrodiilPriority(true)
for _, c in ipairs(CYRO_CASES) do check("[Cyro] " .. c[1], T.Translate(c[1]), c[2]) end
T.SetCyrodiilPriority(false)
for _, c in ipairs(NORMAL_CASES) do check(c[1], T.Translate(c[1]), c[2]) end

print(string.format("wave56_eval: %d passed, %d failed", passed, failed))
if failed > 0 then os.exit(1) end
