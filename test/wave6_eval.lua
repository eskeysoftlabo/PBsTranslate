-- PB's Translate -- Wave 6 (Cycles 46-55) Regression Suite (v1.6.0-dev)
--
-- Locks in structural improvements across Cycles 46-55:
--  46. Multi-word front adverbs in ClauseFront, "can't afford to", "even + comparative", "no matter where/who"
--  47. Semi-negative adverbs ("rarely", "hardly ever"), partial negation ("not everyone", "not even"), negative "even -> すら", "nothing left to", "nowhere to", "take damage"
--  48. MMO reactions & slang ("what a <NP> from ...", "good call on", "hats off to", "you guys are cracked", "heavy"/"clear" nouns, intransitive "shake")
--  49. Complex tense/aspect ("was going to -> つもりでした", "by the time", "since launch", "fps keeps dropping", "get the hang of", "all week/evening")
--  50. Trade & crafting ("WTS <q1> <i1> and <q2> <i2>", "cod me anytime", "can you cod me <NP>?", "mail" verb, "below TTC", "firm price", "bulk discount", "expired listings")
--  51. ESO PvP/BG/IC ("AD/DC emp push", "all hands on deck", "immov pots", "plaguebreak", "barrier is up", "cut off", "bank" verb, "trickle in")
--  52. ESO PvE/Trials/IA ("ESO Logs", "combat logs", "Pearlescent Ward", "Velothi amulet", "Sul-Xan", "Tho'at", "caster/ranged adds", "chain" verb, "wear <gear>")
--  53. Appositive/cleft clauses ("that's why", "chances are", "the problem/thing/good news/bad news is that", "it is <adj/shame> that", "wherever", "the way -> やり方")
--  54. Slang/typo resilience ("hes", "eziest", "bos", "heeler", "ty4g", "had a blast", "catch you all later", "idc + wh")
--  55. Ja->En outgoing chat ("気にしないでください -> no worries", "ゆっくりで大丈夫です -> take your time", "温存してください -> save", "誰か手伝ってくれませんか -> can anyone help?")

dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/engine.lua")
local T = LoadEngine()

local passed, failed = 0, 0
local function check(label, got, want)
	if got == want then
		passed = passed + 1
	else
		failed = failed + 1
		print(string.format("FAIL %-58s\n  got = %s\n  want= %s", label, tostring(got), tostring(want)))
	end
end

local CASES = {
	-- Cycle 46
	{ "sooner or later we will clear this trial", "遅かれ早かれ、この試練をクリアします" },
	{ "little by little our dps is getting better", "少しずつ、私たちのDPSは良くなっています" },
	{ "at first I thought this dungeon was impossible", "最初は、このダンジョンが無理だったと思いました" },
	{ "in the end we managed to get the no death", "最後には、ノーデスを手に入れることができました" },
	{ "in fact, this set is even stronger than Relequen", "実際、このセットはレレクエンよりさらに強いです" },
	{ "from now on let's stack on the boss", "これからは、ボスに固まりましょう" },
	{ "from time to time the server lags out", "ときどき、サーバーはラグ落ちします" },
	{ "I can't afford to gold out all my gear right now", "今すぐ私のすべての装備を金強化する余裕がありません" },
	{ "no matter where you stand, you still take damage", "どこにあなたが立っても、まだダメージを受けます" },
	{ "no matter who joins, we will explain the mechs", "誰が参加しても、ギミックを説明します" },
	{ "believe it or not, I got the lead on my first try", "信じられないかもしれませんが、最初の挑戦で手がかりを手に入れました" },
	{ "to make matters worse, our healer disconnected", "さらに悪いことに、私たちのヒーラーは切断しました" },

	-- Cycle 47
	{ "not everyone has the new dlc yet", "全員がまだ新しいDLCを持っていません" },
	{ "I hardly ever play battlegrounds anymore", "バトルグラウンドをめったにもう遊びません" },
	{ "he rarely misses a raid night", "彼はレイドの日をめったに逃しません" },
	{ "not even the tank survived the wipe mech", "タンクでさえ全滅ギミックを生き残りませんでした" },
	{ "there is nothing left to do in this zone", "このゾーンですることは何も残っていません" },
	{ "the healer had nowhere to go during the AoE", "ヒーラーは範囲攻撃の間行く場所がどこにもありませんでした" },
	{ "I cannot even see the boss through all the effects", "すべての効果を通ってボスすら見られません" },
	{ "you don't even need a mythic for this build", "このビルドのために神話アイテムすら必要ではありません" },

	-- Cycle 48
	{ "my bad, I forgot to block the heavy", "私のミスです、重攻撃をブロックするのを忘れました" },
	{ "don't sweat it, happens to everyone", "気にしないで、誰にでもあるよ" },
	{ "take your time, no rush at all", "ゆっくりでいいよ、全然急がなくていいよ" },
	{ "good call on the ult drop!", "アルティメットドロップの判断がいいです！" },
	{ "that was intense, my hands are shaking", "それは激しかったです、私の手は震えています" },
	{ "what a clutch heal from the healer!", "なんてヒーラーからの神がかった回復でしょう！" },
	{ "you guys are cracked, that clear was so fast", "あなたたちは上手すぎます、そのクリアはとても速かったです" },
	{ "hats off to the tank for holding everything", "全部を持ってくれたタンクに脱帽です" },

	-- Cycle 49
	{ "by the time we got there, the keep had already flipped", "私たちがそこに着いた頃には、砦はもう切り替わりました" },
	{ "been trying to get this motif all week", "このスタイルを一週間ずっと手に入れようとしています" },
	{ "I was going to play tank, but we already have two", "私はタンクを遊ぶつもりでした、私たちはもう2つのを持っています" },
	{ "he has been playing ESO since launch", "彼はリリースからESOを遊んでいます" },
	{ "I will be running dungeons all evening", "ダンジョンを一晩中周回しています" },
	{ "ever since the last update, my fps keeps dropping", "それ以来ずっと、前回のアップデート、私のFPSは下がり続けます" },
	{ "we are finally starting to get the hang of this phase", "ついにこの段階をコツをつかみ始めています" },

	-- Cycle 50
	{ "WTS 100 Dreugh Wax 15k ea, below TTC!", "100個のドレウグのワックスを1個15kで売ります、TTC相場より安め！" },
	{ "WTS 20 Rosin and 10 Kuta, whisper offer", "20個のロジンと10個のクタを売ります、希望価格をささやいてください" },
	{ "WTB Hakeijo 50k each, cod me anytime", "ハケイジョを1個50kで買いたいです、いつでも代金引換で送ってください" },
	{ "sorry, 400k is a firm price", "ごめんなさい、400kは値下げ不可の価格です" },
	{ "my expired listings came back in the mail", "私の期限切れの出品はメールに戻ってきました" },
	{ "can you cod me 200 columbine?", "コロンバイン×200を代金引換で送ってもらえますか？" },
	{ "mail me the mats and I will craft it for free", "私に素材をメールで送ってください、無料でそれをクラフトします" },

	-- Cycle 51
	{ "AD emp push on Chalman, all hands on deck!", "チャルマン砦にドミニオンの皇帝狙い攻勢、総員配置についてください！" },
	{ "make sure to run immov pots in Cyrodiil", "必ずシロディールに行動妨害耐性ポーションを使ってください" },
	{ "purge now, we are covered in plaguebreak!", "今浄化してください、私たちは疫病爆発で覆われています！" },
	{ "barrier is up, push through the breach!", "障壁は発動しています、突破口を押し切ってください！" },
	{ "take the resources first to cut off their transitus", "先に彼らのトランシタスの祠を遮断するために資源を取ってください" },
	{ "stick together in deathmatch, don't trickle in one by one", "デスマッチで一緒にくっついてください、一人ずつバラバラに突っ込まないでください" },

	-- Cycle 52
	{ "can someone upload the logs to esologs after the raid?", "誰か、ESO Logsにレイドの後で戦闘ログをアップロードしてもらえますか？" },
	{ "main tank is wearing Pearlescent Ward and Turning Tide", "メインタンクはパールセントの守りとターニングタイドを装備しています" },
	{ "Coral Riptide and Deadly Strike are top tier on arcanist", "サンゴの激流と致命的な一撃はアルカニストで最強クラスです" },
	{ "Sul-Xan is amazing for trash packs in vet trials", "スルザンはベテラン試練で雑魚グループにはすごいです" },
	{ "pick the defensive vision if we are pushing high arcs", "もし私たちが高アークを押していたら、防御のビジョンを選んでください" },
	{ "don't step on the trap pads during the execute phase", "低体力時のとどめフェーズの間罠床を踏まないでください" },
	{ "interrupt the caster adds as soon as they spawn", "彼らが湧くとすぐに、詠唱雑魚を妨害してください" },
	{ "chain the ranged adds onto the boss please", "ボスの上に遠距離雑魚を鎖で引き寄せてください" },
	{ "great uptimes on major courage and major force!", "勇気(強)と威力(強)にすごい稼働率！" },

	-- Cycle 53
	{ "the problem is that we don't have enough heals", "問題は回復が足りないということです" },
	{ "chances are the server will be down for three hours", "おそらくサーバーは3時間ダウンしています" },
	{ "it is true that this trial takes a lot of practice", "この試練がたくさんの練習を取るのは本当です" },
	{ "it is obvious that he doesn't know the mechanics", "彼がギミックを知っていないのは明らかです" },
	{ "it is a shame that the event ends tomorrow", "明日イベントが終わるのは残念です" },
	{ "wherever the boss jumps, follow him right away", "どこにボスがジャンプしても、すぐに彼についていってください" },
	{ "that's why we always stack on the healer", "だからいつもヒーラーに固まります" },
	{ "this is why you should always eat food before a raid", "だからいつもレイドの前に料理を食べるべきです" },
	{ "the bad news is that our healer just crashed", "悪いニュースは私たちのヒーラーはさっき落ちたということです" },

	-- Cycle 54
	{ "ngl this bos is kinda tough on hm", "正直、このボスはハードモードでちょっときついです" },
	{ "lf1m heeler for vSS, kwtd pst", "あと1人募集、vSS用のヒーラー、ギミック理解者限定、ささやいてください" },
	{ "ty4g everyone! had a blast", "グループありがとう、みんな！とても楽しかったです" },
	{ "idc which trial we do, just wanna clear", "私たちがどの試練をするか気にしません、ちょっとクリアしたいです" },
	{ "imo arc is still the eziest class for solo", "私の考えでは、アルカニストはまだソロのために一番簡単なクラスです" },
	{ "can u inv my friend? hes cp 800 dd", "私の友達を招待してもらえますか？彼はCP 800 DDです" },
}

for _, c in ipairs(CASES) do
	check(c[1], T.Translate(c[1]), c[2])
end

-- Cycle 55: Ja->En outgoing chat (Wave 6)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_EN_CASES = {
	{ "気にしないでください", "no worries" },
	{ "ゆっくりで大丈夫です", "take your time" },
	{ "またよろしくお願いします", "look forward to playing with you again" },
	{ "誰か手伝ってくれませんか？", "can anyone help?" },
	{ "5分後に戻ります", "brb in 5 mins" },
	{ "アルティメットを温存してください", "save ultimate" },
	{ "とても楽しかったです、ありがとう", "had a blast, ty" },
}
for _, c in ipairs(JA_EN_CASES) do
	check("ja->en: " .. c[1], T.TranslateJaToEn(c[1]), c[2])
end

print(string.format("wave6_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
