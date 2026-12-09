-- PB's Translate -- Wave 10 (Cycles 86-95) Regression Suite (v1.6.0-dev)
--
-- Locks in structural improvements across Cycles 86-95:
--  86. Emphatic, elliptical & partial-negation syntax ("if so", "if not", "not really into <NP>", "not much of a <N>", "so do I / neither have I", "not until <NP> <aux> <cl>", "he is not only ... but also ...")
--  87. ESO zones & dungeons (fix ParseItemSpan forward-declaration crash in ChatEngine.lua, "meet me at the <place>", "Mirrormoor incursions", "guild trader hub")
--  88. PC, UI & add-on troubleshooting ("stuck combat", "stutter", "really badly", "latency", "workaround", "minimap", "Combat Metrics", "Wizards Wardrobe", "client -> クライアント", "libraries -> ライブラリ")
--  89. Modal perfects & idioms ("tri-stat potions", "so early/late/fast", "used to main", "back in the day")
--  90. Degree, change & comparative idioms ("by no means", "at best", "at worst", "a few times", "less and less", "next to impossible", "nothing like", "nowhere near <NP>", "way ahead of schedule", "a whole lot <comp>")
--  91. Beginner Q&A & progression (preserve superlative/adj in "the fastest/easiest way to <V>", "make <gold> -> 稼ぐ", "put points into", "slottable", "intricate gear", "a huge chunk of")
--  92. PvP / Cyrodiil / BG / Dueling ("duel", "ambush", "quest turn-in", "cold fire ballistas", "way too hard")
--  93. Long multi-sentence guild chat (fix double "間" in Grammar.lua "for two hours", "heads up", "do not be shy", "teaching trials", "the very last", "best guild ever", "before then", "come back to win", "courtyard", "see you all next week")
--  94. Robustness & user lexicon precedence (protect ESO @AccountID mentions in Tokenizer.lua + vocative split, preserve multi-word user lexicon entries in Grammar.lua)
--  95. Ja->En Wave 7 ("初心者です", "まだ慣れていません", "おすすめの装備はありますか", "よかったらどうぞ", "探していました", "ナイスヒール", "惜しかったですね、次はいけます", "戦闘が解除されません", "画面が固まりました、再起動してきます", "今戻りました、お待たせしました")

dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/engine.lua")
local T = LoadEngine()

local passed, failed = 0, 0
local function check(label, got, want)
	if got == want then
		passed = passed + 1
	else
		failed = failed + 1
		print(string.format("FAIL %-60s\n  got = %s\n  want= %s", label, tostring(got), tostring(want)))
	end
end

local CASES = {
	-- Cycle 86
	{ "if so, we should finish our weekly trials tonight", "もしそうなら、今夜毎週の試練を終わらせるべきです" },
	{ "if not, we can just do random dungeons instead", "もしそうでなければ、ちょうどランダムなダンジョンを代わりにできます" },
	{ "I am not really into PvP, I prefer PvE", "PvPはあまり好きではありません、PvEを好みます" },
	{ "I am not much of a tank, I usually play dps", "たいしたタンクではありません、普段DPSをプレイします" },
	{ "I love running vSS. so do I!", "vSSを周回するのが大好きです。私もです！" },
	{ "I have not cleared vSE HM yet. neither have I.", "まだvSEハードモードをクリアしていません。私も同じです。" },
	{ "he is not only a great tank but also a great raid lead", "彼がすごいタンクなだけでなく、彼はすごいレイドリーダーです" },

	-- Cycle 87
	{ "meet me at the Skingrad wayshrine", "スキングラードウェイシュラインで会いましょう" },
	{ "the Mirrormoor incursions are great for farming", "ミラームーアの侵略は周回することに向いています" },
	{ "where is the guild trader hub in Necrom?", "ギルドトレーダー街はネクロムでどこにありますか？" },
	{ "anyone up for vCA or vRPB for the sticker book?", "誰かvCA or vRPB for theステッカーブックに行きませんか？" },

	-- Cycle 88
	{ "try typing /reloadui, that usually fixes stuck combat", "タイプ/reloaduiを試してください、それは普段戦闘状態が解けないバグを直します" },
	{ "my game is stuttering really badly after the hotfix", "私のゲームは緊急修正の後でとてもひどくカクついています" },
	{ "there is a temporary workaround for the dungeon finder bug", "ダンジョンファインダーバグのために一時的な回避策があります" },
	{ "which addon do you use for your minimap and skyshards?", "ミニマップとスカイシャードのためにどのアドオンを使いますか？" },
	{ "you should install Combat Metrics to check your uptimes", "稼働率を確認するためにCombat Metricsをインストールするべきです" },
	{ "Wizards Wardrobe makes swapping gear and skills super fast", "Wizard's Wardrobeは装備とスキルを切り替えることをとても速くします" },
	{ "my client froze on the loading screen again", "私のクライアントはまたロード画面でフリーズしました" },
	{ "make sure to update your libraries in Minion", "必ずMinionでライブラリを更新してください" },

	-- Cycle 89
	{ "I should have brought more tri-stat potions", "もっと3種回復ポーションを持ってくるべきでした" },
	{ "you should not have pulled the boss so early", "そんなに早くボスを引くべきではありませんでした" },
	{ "I used to main stamina nightblade back in the day", "以前はスタミナナイトブレードを昔はメインで使っていました" },

	-- Cycle 90
	{ "this set is by no means bad for beginners", "このセットは初心者に決して悪くないです" },
	{ "at best, we can finish the first two bosses tonight", "よくても、今夜最初のボス2人を終わらせられます" },
	{ "at worst, we will just wipe a few times and learn", "悪くても、ちょうど数回全滅して、学びます" },
	{ "less and less people are queuing for battlegrounds", "ますます少ない人々がバトルグラウンドのためにキューに入っています" },
	{ "it is next to impossible to solo that world boss", "そのワールドボスをソロでやるのはほとんど不可能です" },
	{ "this new trial is nothing like the old ones", "この新しい試練は古いものとはまったく違います" },
	{ "we are way ahead of schedule tonight", "今夜私たちははるかに予定より早いです" },
	{ "he is a whole lot faster than our old tank", "彼は私たちの古いタンクよりずっと速いです" },
	{ "this build is nowhere near meta, but it is fun", "このビルドはメタには程遠いです、それは楽しいです" },

	-- Cycle 91
	{ "what is the fastest way to power level a new alt?", "新しいサブキャラをパワーレベリングする一番速い方法は何ですか？" },
	{ "make sure to put points into your class passives", "必ずクラスパッシブにポイントを振ってください" },
	{ "which slottable champion points are best for solo play?", "どのスロット用のチャンピオンポイントがソロプレイに一番向いていますか？" },
	{ "do not sell intricate gear, deconstruct it for crafting XP", "複雑特性の装備を売らないでください、クラフト経験値のためにそれを分解してください" },
	{ "do your daily random dungeon for a huge chunk of XP", "大量の経験値のために毎日のランダムなダンジョンをしてください" },
	{ "joining a trading guild is the easiest way to make gold", "トレードギルドに参加するのはゴールドを稼ぐ一番簡単な方法です" },

	-- Cycle 92
	{ "a nightblade ganker just ambushed me at the quest turn-in", "ナイトブレードガンカーがさっきクエスト報告場所で私を待ち伏せしました" },
	{ "we need more meatbags and cold fire ballistas on the breach", "突破口でもっと肉袋とコールドファイアバリスタが必要です" },

	-- Cycle 93
	{ "last night our prog team finally cleared vDSR HM! we had been stuck on Taleria for almost a month, so everyone was screaming on voice chat.", "昨夜私たちの攻略練習チームはついにvDSRハードモードをクリアしました！私たちはほぼ1か月間タレリアで詰まっていました、だから、みんなはボイスチャットで叫んでいました。" },
	{ "I spent three hours farming vBRP for the perfected daggers, and on the very last run my friend got them and traded them to me. best guild ever!", "パーフェクトダガーのためにvBRPを周回するのに、3時間使いました、そして、本当に最後の周回で私の友達は彼らを手に入れて、私に彼らと取引しました。今までで一番いいギルド！" },
	{ "thanks everyone for the super smooth run tonight! we even got the speed run and no death on our first try. see you all next week!", "皆さん、今夜のとても滑らかな周回ありがとう！さえ最初の挑戦でスピードランとノーデスを手に入れました。皆さんまた来週！" },

	-- Cycle 94: @AccountID protection
	{ "@Player_Name-123 can you rez me pls?", "@Player_Name-123、私を蘇生してもらえますか？" },
	{ "thanks @Dragon_Slayer99 for the carry!", "ありがとう、キャリー用の@Dragon_Slayer99！" },
}

for _, c in ipairs(CASES) do
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
end

-- Cycle 94: Multi-word user lexicon precedence
T.SetUserEntries({
	["hands down"] = "圧倒的に",
	["arcane knot"] = "秘術の結び目",
})
local u1 = T.Translate("this is hands down the best guild")
if u1:find("圧倒的に", 1, true) then passed = passed + 1 else failed = failed + 1; print("FAIL user hands down: " .. u1) end
local u2 = T.Translate("carry the arcane knot to the pad")
if u2:find("秘術の結び目", 1, true) then passed = passed + 1 else failed = failed + 1; print("FAIL user arcane knot: " .. u2) end
T.SetUserEntries({})

-- Cycle 95: Ja -> En outgoing chat (Wave 7)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "初心者です、よろしくお願いします", "I'm a beginner, hi, nice to meet you" },
	{ "まだ慣れていません", "I'm still getting used to it" },
	{ "おすすめの装備はありますか？", "any gear recommendations?" },
	{ "どのスキルがいいですか？", "which skill is best?" },
	{ "よかったらどうぞ", "feel free to take it" },
	{ "ありがとうございます、探していました！", "thank you, I was looking for this" },
	{ "ナイスヒール！", "nice heals" },
	{ "ナイスタンク！", "nice tanking" },
	{ "ナイスDPS！", "nice dps" },
	{ "惜しかったですね、次はいけます！", "that was so close, we got it next pull" },
	{ "ちょっと休憩しませんか？", "shall we take a short break?" },
	{ "5分休憩しましょう", "let's take a 5 min break" },
	{ "戦闘が解除されません", "I'm stuck in combat" },
	{ "画面が固まりました、再起動してきます", "my screen froze, restarting my game, brb" },
	{ "今戻りました、お待たせしました", "just got back, sorry to keep you waiting" },
	{ "本当にありがとうございました！", "thank you so much" },
}

for _, c in ipairs(JA_CASES) do
	local got = T.TranslateJaToEn(c[1])
	check(c[1], got, c[2])
end

print(string.format("wave10_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
