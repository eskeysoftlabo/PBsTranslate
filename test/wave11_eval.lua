-- PB's Translate -- Wave 11 (Cycles 96-105) Regression Suite (v1.6.0-dev)
--
-- Locks in structural improvements across Cycles 96-105 (passing the 100-cycle milestone!):
--  96. Verb valency & transitivity ("his dps changed -> 変わりました", "clear <debuffs> -> 解除する", "phase -> フェーズ移行する", "expire -> 切れる", "right when", "go afk", "procs", "deal <direct damage>")
--  97. Appositive, manner & causal clauses (fix "だよう -> なよう", "now that", "so long as", "seeing that", "it makes sense that", "odds are", "dps jumped -> 跳ね上がる")
--  98. ESO arenas & solo content ("Flawless Conqueror", "Spirit Slayer", "Unchained", "master weapons", "try for", "defense sigil", "last round", "Cadwell's Silver", "solo arenas")
--  99. Real-life guild chat ("over the weekend", "rest up", "get off work", "get stuck in traffic", "on the way home", "take care of yourself", "get some sleep", "head off", "see you when you get back")
-- 100. 100-Cycle benchmark ("if you don't mind me asking", "unless I am mistaken", "why bother <V-ing> if <cl>", "there is no point in <V-ing>", "what is the point of <V-ing>", "it does not matter whether", "on and off", "a piece of cake", "bugs out", "once in a blue moon", "right at 8", "hop on", "the whole time", "crown exchanges", "make great progress", "speak up", "it goes without saying", "long story short", "to top it all off", "all in all")
-- 101. Suggestions & confirmations ("why not <V>", "what do you say we <cl>", "30 minutes later", "give it one more try")
-- 102. Economy & crown trading ("current -> 現在の", "verified seller", "gold mats", "stock up", "COD scams")
-- 103. Time idioms ("any minute now", "at the last minute", "stick with", "up until now", "thanks for letting me know")
-- 104. Voice chat & Discord ("hot mic", "deafened", "gear assignments", "progression run", "combat log")
-- 105. Ja->En Wave 8 ("ボイスチャットは聞き専でも大丈夫ですか", "マイクがミュートになっています", "お大事にしてください", "仕事が終わりました", "遅れてすみません", "クラウンの交換レートは今いくらですか", "詐欺に気をつけてくださいね", "今日はここまでにしておきましょう")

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
	-- Cycle 96
	{ "his dps changed a lot after switching sets", "彼のDPSはセットを切り替えた後にたくさん変わりました" },
	{ "the boss cleared all debuffs when it phased", "それがフェーズ移行したとき、ボスはすべてのデバフを解除しました" },
	{ "my food buff just expired mid fight", "私の料理バフはさっき戦闘中に切れました" },
	{ "the queue popped right when I went afk", "私が離席したちょうどそのときに、キューはマッチしました" },
	{ "this set procs whenever you deal direct damage", "あなたが直接ダメージを与えるときはいつでも、このセットは発動します" },

	-- Cycle 97
	{ "it looks like we need one more healer", "ヒーラーがあと1人必要なようです" },
	{ "now that everyone is here, let us start the trial", "みんながここにいるので、試練を始めましょう" },
	{ "now that I have the perfected staff, my dps jumped", "私がパーフェクト杖を持っているので、私のDPSは跳ね上がりました" },
	{ "so long as we stack on crown, we will be fine", "私たちがグループリーダーに集合する限り、私たちは大丈夫です" },
	{ "seeing that it is already midnight, let us call it a night", "それがもう真夜中なので、今日はここまでにしましょう" },
	{ "it makes sense that they nerfed that set", "彼らがそのセットを弱体化したのは納得がいきます" },
	{ "odds are we will get the clear tonight", "おそらく今夜クリアを手に入れます" },

	-- Cycle 98
	{ "I finally got Flawless Conqueror in Maelstrom Arena today!", "今日ついにメイルストローム・アリーナで完璧な征服者を手に入れました！" },
	{ "anyone want to farm Dragonstar Arena for the master weapons?", "誰かがマスター武器のためにドラゴンスター・アリーナを周回したいですか？" },
	{ "we are trying for the Unchained title in Blackrose Prison", "ブラックローズ監獄で鎖を断ち切る者称号を狙っています" },
	{ "grab the defense sigil on the last round if you are struggling", "もし苦戦していたら、最終ラウンドで防衛シジルを掴んでください" },
	{ "solo arenas are the best way to practice your survivability", "ソロアリーナはあなたの生存力を練習する一番いい方法です" },

	-- Cycle 99
	{ "I caught a cold over the weekend", "週末に風邪をひきました" },
	{ "get well soon! rest up and do not worry about the raid", "早く良くなってね！ゆっくり休んでください、レイドについて心配しないでください" },
	{ "I just got off work, logging in now", "さっき仕事を終えました、今ログインしています" },
	{ "sorry I am late, I got stuck in traffic on the way home", "遅れてごめんなさい、帰宅途中に渋滞にはまりました" },
	{ "take care of yourself and get some sleep", "お体に気をつけてください、少し寝てください" },
	{ "I have to wake up early tomorrow, so I will head off after this", "明日早起きしなければなりません、だから、これの後で切り上げます" },
	{ "enjoy your vacation, see you when you get back!", "休暇楽しんでください、戻ってきたらまた会いましょう！" },

	-- Cycle 100
	{ "if you don't mind me asking, what sets are you running?", "差し支えなければ、どんなセットを使っていますか？" },
	{ "why bother farming that set if it is getting nerfed next week?", "もし来週それが弱体化を手に入れていたら、わざわざそのセットを集める意味がありますか？" },
	{ "there is no point in pulling before everyone is buffed up", "みんながバフをかけられている前に、引くことには意味がありません" },
	{ "what is the point of running HM if we already have the title?", "もし私たちがもう称号を持っていたら、ハードモードを周回する意味は何ですか？" },
	{ "it does not matter whether we use warhorn or barrier first", "先に私たちが角笛か障壁を使うかどうかは関係ありません" },
	{ "I have been playing ESO on and off since 2018", "断続的に2018からESOを遊んでいます" },
	{ "this dungeon is a piece of cake once you learn the mechs", "あなたがギミックを学ぶとき、このダンジョンは朝飯前です" },
	{ "every now and then the group finder bugs out", "時々、グループファインダーはバグります" },
	{ "please show up on time so we can start right at 8", "私たちがちょうど8時に始められるように、時間通りに来てください" },
	{ "hop on discord when you get a chance", "チャンスを手に入れるとき、Discordに入ってください" },
	{ "sorry, I had my mic muted the whole time!", "ごめんなさい、マイクをずっとミュートしてもらいました！" },
	{ "always use a trusted middleman for crown exchanges", "いつもクラウン取引のために信頼できる仲介人を使ってください" },
	{ "we are making great progress on the last boss tonight", "今夜最終ボスですごい進歩を遂げています" },
	{ "do not hesitate to speak up if you need a break", "もしあなたに休憩が必要だったら、遠慮なく言うことをためらわないでください" },
	{ "it goes without saying that everyone needs to repair first", "先にみんなが修理する必要があるのは言うまでもありません" },
	{ "long story short, we wiped at 1% because of a disconnect", "要するに、1%で切断のせいで全滅しました" },
	{ "to top it all off, the boss dropped the exact dagger I needed", "おまけに、ボスは私に必要だった正確なダガーを落としました" },
	{ "all in all, that was one of the best raids we have ever had", "全体として、それは一番いいレイドの1つでした" },

	-- Cycle 101
	{ "why not try switching to a frost staff on the back bar?", "氷の杖に裏バーで切り替えることを試しませんか？" },
	{ "why not just skip the first boss?", "ちょうど最初のボスを飛ばしませんか？" },
	{ "what do you say we give it one more try?", "私たちがもう1回試してみるのはどうですか？" },
	{ "would it be possible to start 30 minutes later?", "30分後に始めるのは可能ですか？" },

	-- Cycle 102
	{ "WTB 2000 crowns at 1800:1, verified seller only", "2000個のクラウンをレート1800:1で買います、公認の売り手だけ" },
	{ "gold mats are super cheap right now, good time to stock up", "今すぐゴールド素材はとても安いです、買いだめするためにいい時間" },

	-- Cycle 103
	{ "we finished the trial at the last minute before reset", "リセットの前に試練をぎりぎりで終わらせました" },
	{ "for the time being, let us stick with this strat", "当面の間、この攻略方法を続けましょう" },
	{ "up until now, we have never wiped on the first boss", "これまでのところ、最初のボスで全滅したことがありません" },

	-- Cycle 104
	{ "sorry I was deafened for a minute, what did I miss?", "ごめんなさい、少しの間スピーカーミュートでした、何を逃しましたか？" },
	{ "check the raid channel for the roster and gear assignments", "メンバー表と装備の割り当てのためにレイドチャンネルを確認してください" },
	{ "is anyone streaming our progression run tonight?", "今夜誰かが私たちの攻略練習ランを配信していますか？" },
	{ "I uploaded the combat log to ESO Logs, link is in discord", "ESO戦闘ログに戦闘ログをアップロードしました、リンクはDiscordにあります" },
}

for _, c in ipairs(CASES) do
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
end

-- Cycle 105: Ja -> En outgoing chat (Wave 8)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "ボイスチャットは聞き専でも大丈夫ですか？", "is listen-only okay in voice chat?" },
	{ "マイクがミュートになっています", "your mic is muted" },
	{ "Discordにリンクを貼りました", "I posted the link in Discord" },
	{ "ちょっと体調が悪いので今日は休みます", "I'm feeling a bit under the weather so I'll skip today" },
	{ "お大事にしてください", "get well soon" },
	{ "仕事が終わりました、今から入ります", "just got off work, logging in now" },
	{ "遅れてすみません、すぐ行きます", "sorry I'm late, omw right now" },
	{ "クラウンの交換レートは今いくらですか？", "what's the current crown exchange rate?" },
	{ "詐欺に気をつけてくださいね", "watch out for scammers" },
	{ "今日はここまでにしておきましょう", "let's call it a night" },
}

for _, c in ipairs(JA_CASES) do
	local got = T.TranslateJaToEn(c[1])
	check(c[1], got, c[2])
end

print(string.format("wave11_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
