-- Wave 27 evaluation suite (Cycles 256-265):
--  256. Past modals & regret ("should have stacked", "could have cleared if ...")
--  257. Evaluation, meta & QoL ("game changer", "quality of life update", "underrated", "definitely worth a try", "complete no brainer", "off-meta", "viable")
--  258. ESO PvP Sets & Tactics ("bomb blade", "Dark Convergence", "Vicious Death", "brawlers", "Rallying Cry", "Wretched Vitality", "Plaguebreak", "Rush of Agony", "Dawnbreaker", "Incapacitating Strike")
--  259. Luxury Furnisher & Housing Mats ("Hollow City", "item limit" + hit->達する, "guild housing tour")
--  260. Partitives & quantifiers ("plenty of time", "the majority of", "the rest of")
--  261-262. Modern gamer reactions & banter ("Big W", "no shot <cl>", "say less", "absolutely cracked", "zero deaths", "all night")
--  265. Ja -> En outgoing chat (Wave 24)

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
	-- Cycle 256: Past modals & regret
	{ "We should have stacked on the stairs during that phase", "階段にその段階の間固まるべきでした" },
	{ "We could have cleared if the tank had not disconnected", "もしタンクが切断しなかったら、クリアできたかもしれません" },

	-- Cycle 257: Evaluation, meta & QoL
	{ "That mythic is an absolute game changer for solo arenas", "その神話アイテムはソロアリーナのために絶対的なゲームチェンジャーです" },
	{ "Adding the armory assistant was a huge quality of life update", "武器庫助手を追加するのは巨大な快適性向上アップデートでした" },
	{ "That set is super underrated for four-man dungeons, definitely worth a try", "そのセットは4人用ダンジョンのためにとても過小評価されています、絶対に試す価値があります" },
	{ "Choosing Oakensoul for a one-bar build is a complete no brainer", "ワンバービルドのためにオーケンソウルを選ぶのは完全に当然の選択です" },
	{ "Off-meta builds are totally viable for veteran dungeons", "メタ外のビルドはベテランダンジョンのために完全に実用的です" },

	-- Cycle 258: ESO PvP Sets & Tactics
	{ "Watch out for the bomb blade running Dark Convergence and Vicious Death!", "ダーク・コンバージェンスと悪意の死を使っているボムブレードに気をつけてください！" },
	{ "Most PvP brawlers run Rallying Cry with Wretched Vitality and Balorgh", "ほとんどのPvPブローラーが惨めな活力とバローグで結集の叫びを使います" },
	{ "Plaguebreak and Rush of Agony are still annoying in Cyrodiil", "疫病爆発と苦悶の突進はシロディールでまだうざいです" },
	{ "Line up your burst combo with Dawnbreaker or Incapacitating Strike", "ドーンブレイカーか無力化の一撃で瞬間火力コンボを合わせてください" },

	-- Cycle 259: Luxury Furnisher & Housing Mats
	{ "Did anyone check the luxury furnisher in Hollow City this weekend?", "今週末誰か、虚ろの都で高級家具商人を確認しましたか？" },
	{ "I hit the item limit in my house before finishing the garden", "庭を終わらせる前に家で設置上限に達します" },

	-- Cycle 260: Partitives & quantifiers
	{ "We still have plenty of time before the weekly leaderboard resets", "毎週のランキングがリセットする前に、十分な時間まだ持っています" },
	{ "The majority of the group is already inside the trial", "グループの大多数はもう試練の中にあります" },
	{ "I will mail you the rest of the materials tonight", "今夜あなたに素材の残りをメールで送ります" },

	-- Cycles 261-262: Modern gamer reactions & banter
	{ "Big W everyone, that healer carried hard on the last boss!", "大成功、みんな、そのヒーラーは最終ボスで一生懸命キャリーしました！" },
	{ "Say less, I am swapping to my tank right now", "分かった、今すぐタンクに切り替えています" },
	{ "That tank is absolutely cracked, zero deaths all night", "そのタンクは圧倒的に上手いです、デスなし一晩中" },
}

for _, c in ipairs(CASES) do
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
end

-- Cycle 265: Ja -> En outgoing chat (Wave 24)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "階段に固まるべきでした", "we should have stacked on the stairs" },
	{ "これは本当にゲームチェンジャーです", "this is an absolute game changer" },
	{ "すごい快適性向上アップデートですね", "huge quality of life update" },
	{ "そのセットは絶対に試す価値があります", "that set is definitely worth a try" },
	{ "メタ外のビルドでも十分実用的です", "off-meta builds are totally viable" },
	{ "ボムブレードに気をつけてください", "watch out for the bomb blade" },
	{ "虚ろの都の高級家具商人を見ましたか？", "did you check the luxury furnisher in Hollow City?" },
	{ "家の設置上限に達してしまいました", "I hit the item limit in my house" },
	{ "残りの素材は今夜メールで送ります", "I'll mail you the rest of the mats tonight" },
	{ "大成功です、ヒーラーがキャリーしました", "big W, healer carried hard" },
	{ "了解、今すぐタンクに切り替えます", "say less, swapping to my tank right now" },
	{ "そのタンク圧倒的に上手いですね", "that tank is absolutely cracked" },
	{ "一晩中デスなしでした", "zero deaths all night" },
	{ "本当にクリアしたなんて信じられません", "no shot we actually cleared that" },
}

for _, c in ipairs(JA_CASES) do
	local got = T.TranslateJaToEn(c[1])
	check(c[1], got, c[2])
end

print(string.format("wave27_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
