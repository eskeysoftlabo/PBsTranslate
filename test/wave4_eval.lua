-- PB's Translate -- Wave 4 (Cycle 31+) Regression Suite (v1.6.0-dev)
--
-- Locks in structural improvements from Cycle 31:
--  - Correlative comparatives: "the <comp1> <cl1>, the <comp2> <cl2>"
--  - Multiplier comparisons: "twice/half/<N> times as much/many [N] as <NP>" & "the <adj> one"
--  - English "-es" stem orthography fix ("loses" != "los", "hates" != "hat") & 3sg verb fallback
--  - "anyone who ..." relative subject (x+pn retention in S.Translate)
--  - Contact relative vs REPORT that-clause disambiguation & ditransitive relative gap ("the build I sent you")
--  - "get + past participle" passive priority, passive imperatives ("don't get rooted"), "for being afk"
--  - "be worth <V-ing / NP>"
--  - "neither <NP1> nor <NP2>", "not only ... but also ...", "as if", "be about to <V>", "whether ... or not"
--  - Abstract-subject "be + V-ing" gerund complement ("the only thing I care about is clearing the trial")
--  - User dictionary precedence over new rules

dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/engine.lua")
local T = LoadEngine()

local passed, failed = 0, 0
local function check(label, got, want)
	if got == want then
		passed = passed + 1
	else
		failed = failed + 1
		print(string.format("FAIL %-55s\n  got = %s\n  want= %s", label, tostring(got), tostring(want)))
	end
end

local CASES = {
	-- Correlative comparatives
	{ "the more you practice, the easier it gets", "練習するほど、それは簡単になります" },
	{ "the faster we burn the boss, the fewer adds spawn", "私たちが速くボスに火力を集中するほど、もっと少ない雑魚は湧きます" },
	{ "the longer we wait, the harder this gets", "私たちが長く待つほど、これは難しくなります" },

	-- Multiplier comparisons & "the <adj> one"
	{ "this set does twice as much damage as the old one", "このセットは古いものの2倍のダメージを与えます" },
	{ "it costs half as much as last week", "それは先週の半分かかります" },
	{ "he has twice as many achievements as me", "彼は私の2倍の実績を持っています" },
	{ "I want a better one", "もっといいものが欲しいです" },

	-- "anyone who ..." & "-es" orthography fix ("loses", "hates")
	{ "anyone who dies loses the buff", "死ぬ人は誰でもバフを失くします" },
	{ "anyone who needs a port can whisper me", "テレポートが必要な人は誰でも私をささやけます" },
	{ "anyone who wants to join can type x", "参加したい人は誰でもxを入力できます" },
	{ "he hates this boss", "彼はこのボスが嫌いです" },

	-- Contact relative clauses vs REPORT that-clause & ditransitive gap
	{ "do you remember the set he recommended?", "彼がおすすめしたセットを覚えていますか？" },
	{ "did you find the build I sent you?", "私があなたに送ったビルドを見つけましたか？" },
	{ "I forgot the name of the boss we fought", "私たちが戦ったボスの名前を忘れました" },

	-- "get + pp" passive, passive imperative, "for being afk"
	{ "don't get rooted in the red circle", "赤い範囲内に動きを封じられないでください" },
	{ "he got kicked from the group for being afk", "彼はグループから離席しているせいでキックされました" },
	{ "I got healed just in time", "ぎりぎり間に合って回復されました" },

	-- "be worth <V-ing / NP>"
	{ "is it worth farming this set?", "このセットを集める価値はありますか？" },
	{ "it is worth spending gold on good food", "いい料理でゴールドを使う価値があります" },
	{ "it is not worth waiting two hours for a queue", "キューのために2時間待つ価値はありません" },
	{ "that motif is definitely worth the price", "そのスタイルは絶対に値段の価値があります" },

	-- "neither ... nor ...", "not only ... but also ..."
	{ "neither the tank nor the healer died", "タンクもヒーラーも死にませんでした" },
	{ "I have neither the time nor the gold for this", "これのために時間もゴールドも持っていません" },
	{ "not only is it strong, but it is also easy to use", "それが強いだけでなく、使うのも簡単です" },
	{ "this set is not only cheap but also strong", "このセットが安いだけでなく、それは強いです" },

	-- "as if", "be about to", "whether ... or not", ToPlain "ありません" -> "ない"
	{ "he plays as if he has never seen this mech before", "まるで以前彼がこのギミックを見たことがないかのように、彼は遊びます" },
	{ "it feels as if the server is about to crash", "まるでサーバーは落ちるところかのような気がします" },
	{ "whether you like it or not, we need a healer", "気に入っているかどうかにかかわらず、ヒーラーが必要です" },

	-- Abstract-subject "be + V-ing" gerund complement
	{ "the only thing I care about is clearing the trial", "私が気にかける唯一のものが試練をクリアすることです" },

	-- Cycle 32: Gerunds, spend/waste, have trouble, keep/stop from, without/instead of, busy, can't help, sorry for, no use
	{ "I spent three hours farming this lead", "この手がかりを集めるのに、3時間使いました" },
	{ "don't waste your gold upgrading purple gear", "紫装備を強化するのに、ゴールドを無駄にしないでください" },
	{ "I am having trouble finding a group for vSS", "vSSのためにグループを見つけるのに、苦労しています" },
	{ "he had a hard time keeping taunt on the boss", "ボスで挑発を維持するのに、彼は苦労しました" },
	{ "the lag kept me from dodging the heavy attack", "ラグは重攻撃を回避するのを妨げました" },
	{ "nothing can stop us from clearing this tonight", "何も私たちが今夜これをクリアするのを止められません" },
	{ "use a heavy attack instead of spamming skills", "スキルをスパムする代わりに重攻撃を使ってください" },
	{ "we should farm dungeons instead of buying gear", "装備を買う代わりにダンジョンを周回するべきです" },
	{ "he pulled the boss without waiting for the tank", "彼はタンクを待たずにボスを釣りました" },
	{ "you can clear this without using any potions", "ポーションを使わずにこれをクリアできます" },
	{ "sorry for pulling the boss early", "ボスを早く釣ってごめんなさい" },
	{ "we are busy running a trial right now", "私たちは今すぐ試練を周回するので忙しいです" },
	{ "it is no use trying to solo this world boss", "このワールドボスをソロでやってみるのは無駄です" },
	{ "I can't help laughing at that wipe", "その全滅を笑わずにはいられません" },

	-- Cycle 33: Purpose, result & degree (so that, in order to, so as not to, <adj> enough to, too...for...to, it is <adj> of/for...to, even <NP>)
	{ "stack behind the boss so that the healer can reach everyone", "ヒーラーがみんなに届けるように、ボスの後ろで固まってください" },
	{ "we need more dps in order to skip this phase", "この段階を飛ばすために、もっとDPSが必要です" },
	{ "in order to unlock this skin, you have to clear vSS", "このスキンを解除するために、vSSをクリアしなければなりません" },
	{ "this boss hits so hard that even the tank died", "このボスがとても一生懸命叩くので、タンクでさえ死にました" },
	{ "this dungeon is too hard for a beginner to solo", "このダンジョンは初心者には難しすぎてソロでやれません" },
	{ "my dps is high enough to clear vet trials", "私のDPSはベテラン試練をクリアするのに十分高いです" },
	{ "is my gear good enough to run vRG?", "私の装備はvRGを周回するのに十分いいですか？" },
	{ "I am not fast enough to dodge that mech", "そのギミックを回避するのに十分速くないです" },
	{ "it is nice of you to help new players", "新しいプレイヤーを手伝うなんていいです" },
	{ "it was kind of him to give me that motif", "彼が私にそのスタイルをあげるなんて親切でした" },
	{ "it is important for everyone to know the mechanics", "みんなにとってギミックを知っているのは重要です" },
	{ "it is hard for a new player to learn this trial", "新しいプレイヤーにとってこの試練を学ぶのは難しいです" },
	{ "it is impossible for us to clear without a tank", "私たちにとってタンクなしでクリアするのは無理です" },
	{ "we brought extra food in case the raid runs long", "レイドが長引く場合に備えて、追加の料理を持ってきました" },
	{ "he left early so as not to miss his train", "彼の電車を逃さないように、彼は早く出ました" },

	-- Cycle 34: SVOC, causatives, perception & get/have + O + pp
	{ "this set makes the fight much easier", "このセットは戦いをずっと簡単にします" },
	{ "the patch made nightblade really strong", "パッチはナイトブレードを本当に強くしました" },
	{ "this bug is driving me crazy", "このバグは私をおかしくさせています" },
	{ "keep your buffs up during the fight", "戦いの間バフを維持してください" },
	{ "I need to get my gear repaired before the raid", "レイドの前に装備を修理してもらう必要があります" },
	{ "can you get this weapon golded for me?", "私のためにこの武器を金強化してもらえますか？" },
	{ "he had his account hacked last week", "先週彼は彼のアカウントをハッキングされました" },
	{ "they consider this trial the hardest in the game", "彼らはゲームでこの試練を一番難しいとみなします" },

	-- Cycle 35: Multi-word phrasal verbs, indirect wh-clauses & collocations
	{ "don't give up on this boss yet", "まだこのボスを諦めないでください" },
	{ "take advantage of the double xp event", "2倍経験値イベントを活用してください" },
	{ "don't fall behind the group", "グループに遅れをとらないでください" },
	{ "I don't want to miss out on the event tickets", "イベントチケットを逃したくないです" },
	{ "he turned down the raid invite because of work", "彼は仕事のせいでレイド招待を断りました" },
	{ "can you look into why my dps dropped?", "私のDPSがなぜ下がったか調べてもらえますか？" },
	{ "we ran out of soul gems halfway through the trial", "試練の途中で魂石を使い果たしました" },
	{ "make sure to pick up the daily quest before we go", "私たちが行く前に、必ずデイリークエストを受けてください" },
	{ "the raid leader broke down the mechanics for us", "レイドリーダーは私たちのためにギミックを分かりやすく説明しました" },
	{ "let's figure out what went wrong on that pull", "そのプルで何をうまくいかなくなったか突き止めましょう" },

	-- Cycle 36: ESO practical chat, item links, imperative + or, synergies & gear
	{ "WTB |H1:item:54173:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0|h|h 50k pst", "|H1:item:54173:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0|h|hを50kで買いたいです、ささやいてください" },
	{ "our guild has all attunable crafting stations and a transmutation station", "私たちのギルドはすべての調和可能なクラフト台と変性台を持っています" },
	{ "synergize the orbs to get your resources back", "あなたの資源をもらうためにオーブのシナジーを使ってください" },
	{ "roll dodge the cone or you will get one shot", "扇状攻撃をロール回避してください、さもないと一撃で倒されます" },
	{ "swap to your back bar and refresh your dots", "裏バーに切り替えてください、継続ダメージを更新してください" },
	{ "we need more penetration for this fight, put on Alkosh", "この戦いのためにもっと貫通が必要です、アルコシュを装備してください" },

	-- Cycle 37: Pseudo-clefts, wish, shouldn't have <pp>, would rather, it is about time
	{ "what I mean is that we need more heals", "言いたいのは私たちにもっと回復が必要だということです" },
	{ "what you need to do is block the heavy attack", "する必要があるのは重攻撃をブロックすることです" },
	{ "all you have to do is stay out of red", "やるべきことは赤から離れることだけです" },
	{ "all I want is one more lead", "欲しいのはあと1つの手がかりだけです" },
	{ "I wish I had saved my ult for execute", "処刑フェーズのために私がアルティメットを温存したらよかったのに" },
	{ "you shouldn't have pulled without the tank", "タンクなしで引くべきではありませんでした" },
	{ "I would rather farm dungeons than do pvp", "PvPをするよりダンジョンを周回する方がいいです" },
	{ "I'd rather wait for a real tank", "むしろ本物なタンクを待つ方がいいです" },
	{ "it is about time we cleared this boss", "そろそろ私たちがこのボスをクリアする頃です" },
}

for _, c in ipairs(CASES) do
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
end

-- Cycle 38: Ja->En outgoing chat translation improvements
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_EN_CASES = {
	{ "準備はいいですか？", "ready?" },
	{ "蘇生お願いします", "rez pls" },
	{ "テレポートしてもいいですか？", "can I port?" },
	{ "赤い範囲から離れてください", "please stay out of red circle" },
	{ "ボスを引っ張ります", "pull boss" },
	{ "いくらで売っていますか？", "how much are you selling it for?" },
	{ "また今度よろしくお願いします", "see you next time" },
	{ "英語が苦手です、すみません", "my English is not good, sorry" },
}
for _, c in ipairs(JA_EN_CASES) do
	local got = T.TranslateJaToEn(c[1])
	check("ja->en: " .. c[1], got, c[2])
end

-- User dictionary precedence check
T.SetUserEntries({ worth = "v:値打ちがある/5" })
local u1 = T.Translate("is it worth farming this set?")
if not u1:find("値打ち", 1, true) then
	failed = failed + 1
	print("FAIL user override worth: got=" .. tostring(u1))
else
	passed = passed + 1
end
T.SetUserEntries({})

print(string.format("wave4_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
