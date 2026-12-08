-- PB's Translate -- Wave 7 (Cycles 56-65) Regression Suite (v1.6.0-dev)
--
-- Locks in structural improvements across Cycles 56-65:
--  56. Epistemic modals ("must be <V-ing>", "ought to", "might/may want to", "better off <V-ing>", "one shot" verb)
--  57. Non-restrictive ", which ..." ("which means", "which is why", "in which case", "damage shield", "once or twice")
--  58. Daily chat ("day off", "pouring rain", "freezing cold", "walk <dog>", "stay up")
--  59. Negative infinitives ("not to <V>": try/be careful/tell/make sure not to, "do not hesitate to", "do not bother <V-ing>")
--  60. Superlatives & equative comparisons ("not as <adj> as <clause>", "the [exact] same <NP> as <NP>", "the <N> one", "the more <N> <S> <V>, the <comp2> <S> <V>", "hands down", "easily the <sup.", Conjugate "あります->ある")
--  61. Verb+preposition collocations ("work on", "disagree with", "complain about/に", "benefit from", "lead to" with "leads", "result in", "の"-attributive adjectives "メインの/全体の")
--  62. ESO Housing/Events/ToT ("before/after <V-ing>", "at <N> (>24)", "tons of", "parsing dummy", "furnishing slots", "chest piece", "Whitestrake Mayhem", "New Life Festival", "Anniversary Jubilee", "polymorph", "Master Angler", "whistle")
--  63. Multi-sentence guild chat ("something/anything/nothing + <adj>", "let us -> let's", "a <N> min <noun>", "should be fine -> はず", leading "so", standalone "after <NP>", "as close to <NP> as possible", "act up", "back to full", "sorry in advance")
--  64. Edge cases & robustness (ALL CAPS, "& -> and", "<price> total/each", "both in <A> & <B>", "<V1>/<V2>", "ulti", "wait on", "grab coffee")
--  65. Ja->En Wave 4 ("お先に失礼します", "今ログインしました", "トイレに行ってきます", "〜がなくなりました", "少しラグいです", "もう一回やりましょう", "あと1回だけ行けますか", "装備を変えてきます", "準備できたら教えてください", "また明日よろしくお願いします")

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
	-- Cycle 56
	{ "he must be lagging right now", "今すぐ彼はラグっているに違いありません" },
	{ "you ought to repair your gear before we pull", "私たちが引く前に、装備を修理するべきです" },
	{ "you might want to slot a damage shield", "ダメージシールドをセットした方がいいです" },
	{ "we are better off skipping the first boss", "最初のボスを飛ばした方がいいです" },
	{ "that heavy attack will one shot you", "その重攻撃はあなたを一撃で倒します" },

	-- Cycle 57
	{ "we wiped twice, which means we need more dps", "2回全滅しました、つまりもっとDPSが必要です" },
	{ "he disconnected, which is why we are waiting", "彼は切断しました、だから待っています" },
	{ "the tank might dc, in which case I can swap", "タンクは切断するかもしれません、その場合は切り替えられます" },
	{ "I only ran it once or twice", "私はそれだけを1、2回周回しました" },

	-- Cycle 58
	{ "it is pouring rain outside today", "それは今日土砂降りです" },
	{ "it is freezing cold tonight", "今夜それは凍えるほど寒いです" },
	{ "brb in 5 mins, need to walk my dog", "すぐ戻ります、5分に、私の犬を散歩させる必要があります" },
	{ "I have a day off tomorrow so I can stay up late", "明日休みを持っていますので、夜更かしできます" },

	-- Cycle 59
	{ "try not to stand in the red circles", "赤い範囲内に立たないようにしてください" },
	{ "be careful not to pull the adds", "雑魚を釣らないように気をつけてください" },
	{ "I told him not to trigger hard mode", "彼にハードモードを引き起こさないように言いました" },
	{ "make sure not to step on the mines", "必ず地雷を踏まないようにしてください" },
	{ "do not hesitate to ask if you need help", "もしあなたに助けが必要だったら、聞くことをためらわないでください" },
	{ "do not bother repairing yet", "わざわざまだ修理する必要はありません" },

	-- Cycle 60
	{ "this is one of the best builds for solo play", "これはソロプレイのために一番いいビルドの1つです" },
	{ "he is the fastest runner on the team", "彼はチームで一番速いランナーです" },
	{ "normal vSS is not as hard as people say", "普通なvSSは人々が言うほど難しくないです" },
	{ "this dungeon is not as bad as I thought", "このダンジョンは私が思ったほど悪くないです" },
	{ "this build is just as strong as the meta one", "このビルドはちょうど流行のものと同じくらい強いです" },
	{ "he is wearing the exact same set as me", "彼は私とまったく同じセットを装備しています" },
	{ "we have the same raid schedule as last month", "先月と同じレイド予定を持っています" },
	{ "the more damage you do, the faster it dies", "もっとダメージを与えるほど、それはもっと速く死にます" },
	{ "the sooner we start, the sooner we finish", "私たちが早く始めるほど、もっと早く終わらせます" },
	{ "this is hands down the best guild I have ever joined", "これは文句なしで今までで一番いいギルドです" },
	{ "she is easily the best healer I know", "彼女は間違いなく私が知っている一番いいヒーラーです" },

	-- Cycle 61
	{ "I am working on my rotation right now", "今すぐスキル回しに取り組んでいます" },
	{ "I have to disagree with that build choice", "そのビルド選択に反対しなければなりません" },
	{ "stop complaining about the nerf", "弱体化に文句を言わないでください" },
	{ "the trial consists of three main bosses", "試練はメインのボス3人から成り立ちます" },
	{ "the whole group benefits from major courage", "全体のグループは勇気(強)から恩恵を受けます" },
	{ "bad positioning leads to instant wipes", "悪い位置取りは即全滅につながります" },
	{ "missing a block results in a one shot", "ブロックを逃すのは即死攻撃につながります" },
	{ "we finally succeeded in clearing vRG", "ついにvRGをクリアすることに成功しました" },

	-- Cycle 62
	{ "do you have a parsing dummy in your house?", "家で火力測定ダミーを持っていますか？" },
	{ "I need to buy another outfit slot on sale", "別の外見枠をセール中で買う必要があります" },
	{ "which dye did you use on your chest piece?", "胴体装備でどの染料を使いましたか？" },
	{ "remember to spend your event tickets at the Impresario before capping", "忘れずに上限に達する前に支配人でイベントチケットを使ってください" },
	{ "buff up before pulling the boss", "ボスを釣る前にバフをかけてください" },
	{ "we can trade gear after clearing the trial", "試練をクリアした後に装備を交換できます" },
	{ "Whitestrake Mayhem is great for farming AP", "ホワイトストレークの騒乱はアライアンスポイントを周回することに向いています" },
	{ "Witches Festival gives double XP with the whistle", "魔女祭りは笛で経験値2倍をあげます" },
	{ "Anniversary Jubilee boxes drop tons of motif pages", "アニバーサリー・ジュビリー箱がたくさんのモチーフページを落とします" },
	{ "I finally unlocked the Beast personality from vMoS", "ついにvMoSから野獣の個性を解除しました" },
	{ "which polymorph is that?", "それはどの変身ですか？" },
	{ "my furnishing slots are completely full at 700", "私の家具枠は700に完全にいっぱいです" },

	-- Cycle 63
	{ "sorry I died there, my game froze for like 3 seconds. should be fine now.", "ごめんなさい、そこで死にました、私のゲームは3秒間フリーズしました。今大丈夫なはずです。" },
	{ "I am still learning the mechanics for this trial, so please tell me if I do something wrong.", "まだこの試練のためにギミックを学んでいます、だから、私が何か間違ったことをするかどうか教えてください。" },
	{ "after this run, I have to head out for dinner. thanks for having me everyone!", "この周回の後に、夕ごはんのために出かけなければなりません。誘ってくれてありがとう、みんな！" },
	{ "if you want to improve your dps, try keeping your dots up as close to 100% as possible.", "もしDPSを上達したかったら、あなたの継続ダメージをできるだけ100%に近く維持することを試してください。" },
	{ "make sure to interrupt the healer add first, otherwise it will heal the boss back to full.", "必ず先に回復雑魚を妨害してください、そうでなければ、それはボスを満タンに回復します。" },
	{ "my internet has been acting up all day, so I might dc mid fight. sorry in advance.", "私のインターネットは一日中調子が悪くなっています、だから、戦闘中に切断するかもしれません。先に謝っておきます。" },
	{ "we wiped at 3%, that was so close! let us take a 5 min break and go again.", "3%で全滅しました、すごく惜しかったですね！5分の休憩を取りましょう、また行ってください。" },

	-- Cycle 64
	{ "STOP ATTACKING THE BOSS!!!", "ボスを攻撃しないでください！" },
	{ "WHERE IS EVERYONE???", "みんなはどこにいますか？" },
	{ "WTS [Dreugh Wax] x10 and [Kuta] x20 50k total", "売ります、[ドレウグのワックス] x10と[クタ] x20合計50k" },
	{ "LF2M vDSR (HM) - link achieve & kwtd", "あと2人募集、vDSR、ハードモード、実績リンク必須、ギミック理解者限定" },
	{ "brb 2-3 mins, gotta grab coffee", "すぐ戻ります、2-3分、コーヒーを取ってこなければなりません" },
	{ "boss is at 15% - save ulti for execute!", "ボスは15%にいます、処刑フェーズのためにアルティメットを温存してください！" },
	{ "tank + healer ready, waiting on 1 dps", "タンク+ヒーラーは準備ができています、DPS1人を待っています" },
	{ "this build works both in PvE & PvP", "このビルドはPvEとPvPで両方機能します" },
}

for _, c in ipairs(CASES) do
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
end

-- Cycle 65: Ja -> En outgoing chat (Wave 4)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "今日はありがとうございました", "thanks for today" },
	{ "お先に失礼します", "gotta go, see you later" },
	{ "今ログインしました", "just logged in" },
	{ "ちょっとトイレに行ってきます", "brb bio" },
	{ "ポーションが切れました", "potion ran out" },
	{ "修理キットがなくなりました", "repair kits ran out" },
	{ "少しラグいです", "I'm lagging a bit" },
	{ "誰か共有できるクエストはありますか？", "anyone have a quest to share?" },
	{ "蘇生ありがとうございます", "thanks for the rez" },
	{ "もう一回やりましょう", "let's try one more time" },
	{ "あと1回だけ行けますか？", "can we do one more run?" },
	{ "装備を変えてきます", "going to change gear" },
	{ "準備できたら教えてください", "let me know when you're ready" },
	{ "また明日よろしくお願いします", "see you tomorrow!" },
}

for _, c in ipairs(JA_CASES) do
	local got = T.TranslateJaToEn(c[1])
	check(c[1], got, c[2])
end

print(string.format("wave7_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
