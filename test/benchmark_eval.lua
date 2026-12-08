-- Comprehensive real-world ESO & online game chat benchmark regression suite (1.6.0-dev).
-- Covers 8 categories: Trade/Crafting, Dungeon/Trial, Cyrodiil/PvP, Overland/Quests,
-- Online Game Slang/Tech, Natural Conversation, Complex Grammar, and Typos/Telegraphic.
--
-- Run with Lua 5.4 or LuaJIT: lua test/benchmark_eval.lua

dofile("test/engine.lua")
local T = LoadEngine()

-- { mode ("normal"|"cyro"), input, expected }
local cases = {
	-- A. Trade / Crafting / Economy
	{ "normal", "WTS 100 dreugh wax 15k ea PMO", "100個のドレウグのワックスを1個15kで売ります、希望価格をささやいてください" },
	{ "normal", "WTB 50 kuta 3k each COD", "50個のクタを1個3kの代金引換で買います" },
	{ "normal", "WTS 5 tempering alloy 10k ea", "5個の鍛造用合金を1個10kで売ります" },
	{ "normal", "WTB 100 corn flower COD", "100個のヤグルマギクを代金引換で買いたいです" },
	{ "normal", "WTS 3 potent nirncrux PMO", "3個の強力なニルンクルクスを売ります、希望価格をささやいてください" },
	{ "normal", "WTS gold mats, pst with offer", "ゴールド素材を売りたいです、希望価格をささやいてください" },
	{ "normal", "LF master crafter to make me a set, have mats", "私にセットを作るためにマスタークラフターを探しています、素材は持っています" },
	{ "normal", "can someone craft me a training set? I have mats", "誰か、私に訓練特性セットをクラフトしてもらえますか？素材を持っています" },
	{ "normal", "I can tip well", "上手にチップを払えます" },
	{ "normal", "lf werewolf bite pls, can tip", "ウェアウルフの噛みつきを探しています、チップを払えます" },
	{ "normal", "sent via cod, thanks!", "代金引換経由で送りました、ありがとう！" },
	{ "normal", "check your mail, I sent it", "メールを確認してください、それを送りました" },
	{ "normal", "price check on chromium plating", "クロムめっきの相場を教えてください" },
	{ "normal", "pc on perfect roe pls", "完璧な魚卵の相場を教えてください" },
	{ "normal", "cod me 25k", "25kの代金引換で送ってください" },

	-- B. Dungeon / Trial / Raid
	{ "normal", "lfm vss normal chill run, all welcome", "メンバー募集中、vSSノーマルまったり周回、誰でも歓迎" },
	{ "normal", "lf 1t 1h 3dd vdsr prog, link clear", "vDSR攻略練習、タンク1人・ヒーラー1人・DPS3人募集、クリア実績をリンクしてください" },
	{ "normal", "lf 1t 2dd vka normal", "vKAノーマル、タンク1人・DPS2人募集" },
	{ "normal", "need 1 more dps for vet daily pledge", "ベテランデイリー誓約のためにあと1人のDPSが必要です" },
	{ "normal", "still need a healer for vet dungeon?", "まだベテランダンジョンのためにヒーラーが必要ですか？" },
	{ "normal", "anyone up for random normal?", "誰かランダムノーマルダンジョンに行きませんか？" },
	{ "normal", "anyone up for vma?", "誰かvMAに行きませんか？" },
	{ "normal", "first time in this dungeon, any tips?", "このダンジョンは初めてです、何かコツはありますか？" },
	{ "normal", "can we do hm on last boss?", "最終ボスでハードモードをしてもいいですか？" },
	{ "normal", "let's try hm, if we wipe twice we skip", "ハードモードを試しましょう、もし2回全滅したら、飛ばします" },
	{ "normal", "save your ult for execute", "処刑フェーズのためにアルティメットを温存してください" },
	{ "normal", "save your ult for the last boss", "最終ボスのためにアルティメットを温存してください" },
	{ "normal", "don't forget to take synergies", "シナジーを取るのを忘れないでください" },
	{ "normal", "interrupt the healer adds", "ヒーラー雑魚を妨害してください" },
	{ "normal", "stay out of the red circles", "赤い範囲から離れてください" },
	{ "normal", "move away from the group if you get the bomb", "もし爆撃をもらったら、グループから離れてください" },
	{ "normal", "need warhorn on next pull", "次のプルで角笛が必要です" },
	{ "normal", "pop warhorn on pull", "プルで角笛を発動してください" },
	{ "normal", "who is running spell power cure?", "誰がスペルパワーキュアを使っていますか？" },
	{ "normal", "what gear do you run on arcanist?", "アルカニストにどんな装備を使いますか？" },
	{ "normal", "I can swap to healer if needed", "ヒーラーに切り替えられます、必要なら" },
	{ "normal", "I can swap to dps if needed", "DPSに切り替えられます、必要なら" },
	{ "normal", "my food ran out, give me a sec", "私の料理は切れました、ちょっと待ってください" },
	{ "normal", "my potion ran out", "私のポーションは切れました" },
	{ "normal", "gg, that was super clean", "お疲れさまでした、それはとてもきれいでした" },
	{ "normal", "sure, trade me after the boss", "もちろん、ボスの後で私と取引してください" },
	{ "normal", "drop the daily quest and I will share mine", "デイリークエストを破棄してください、私のものを共有します" },

	-- C. Cyrodiil / PvP
	{ "cyro", "need wall repairs at roe inner", "ローベック砦の内門で壁修理が必要です" },
	{ "cyro", "drop oils on the breach", "突破口に燃え盛る油を置いてください" },
	{ "cyro", "they are breaching the inner wall", "彼らは内壁を突破しています" },
	{ "cyro", "push out and clear the rams", "押し出してください、破城槌を破壊してください" },
	{ "cyro", "scroll is moving towards brk", "星霜の書はブルーロード砦の方へ動いています" },
	{ "cyro", "nice defense guys, well played", "いい防衛、みんな、ナイスプレイ" },

	-- D. Overland / Quests / Exploration
	{ "normal", "can someone share the wb daily?", "誰か、ワールドボスデイリーを共有してもらえますか？" },
	{ "normal", "any taxi to Galen?", "ガレンへ移動させてくれる人はいますか？" },
	{ "normal", "any taxi to High Isle?", "ハイアイルへ移動させてくれる人はいますか？" },
	{ "normal", "need a port to West Weald pls", "ウェストウィールドへのテレポートが必要です" },
	{ "normal", "need a port to Summerset pls", "サマーセットへのテレポートが必要です" },
	{ "normal", "world boss is up, need help", "ワールドボスは湧いています、助けが必要です" },
	{ "normal", "dolmen is up, hurry", "ドルメンは湧いています、急いで" },
	{ "normal", "heavy sack over here", "ここに重い袋があります" },
	{ "normal", "where does the event quest start?", "イベントクエストはどこで始まりますか？" },
	{ "normal", "how do I unlock scribing?", "どうやって書記を解除しますか？" },

	-- E. Online Game Slang / Status / Tech
	{ "normal", "sry my controller died", "ごめんなさい、私のコントローラーは切れました" },
	{ "normal", "I'm stuck in combat, can't mount", "戦闘状態が解除されません、マウントに乗れません" },
	{ "normal", "my skills aren't firing at all", "私のスキルは全く発動していません" },
	{ "normal", "gotta relog real quick, audio bugged", "すぐ再ログインしなければなりません、音声はバグっています" },
	{ "normal", "no worries at all, take your time", "全然気にしないでください、ゆっくりでいいよ" },
	{ "normal", "no worries at all, we got this", "全然気にしないでください、私たちならいける" },
	{ "normal", "oops wrong button lol", "おっと、ボタンを間違えました、(笑)" },
	{ "normal", "that was so close!", "すごく惜しかったですね！" },
	{ "normal", "we almost had it, one more try", "あと少しでした、もう一度" },
	{ "normal", "I have to head out after this run", "この周回の後で出かけなければなりません" },
	{ "normal", "thanks for having me, see you all later", "誘ってくれてありがとう、皆さんまた後で" },

	-- F. Natural Everyday / Guild Conversation
	{ "normal", "hey everyone, how's it going?", "やあ、みんな、調子はどうですか？" },
	{ "normal", "happy to help anytime!", "いつでも喜んで手伝います！" },
	{ "normal", "do you play on console or pc?", "コンソールかPCで遊びますか？" },
	{ "normal", "what time zone are you in?", "どんなタイムゾーンにいますか？" },
	{ "normal", "what class is the easiest for solo?", "どんなクラスがソロのために一番簡単ですか？" },
	{ "normal", "I've been farming this dungeon all day and still no drop", "このダンジョンを一日中周回しています、まだドロップがありません" },
	{ "normal", "I think it was from a crown crate", "それがクラウン箱のものだったと思います" },
	{ "normal", "let me know if you ever want to run dungeons together", "もしダンジョンを一緒に周回したかったら、知らせてください" },
	{ "normal", "sounds like a plan!", "いいですね、そうしましょう！" },
	{ "normal", "I'll be on again tonight around 9", "今夜9時ごろまたログインします" },
	{ "normal", "I'll be on again tomorrow around 8", "明日8時ごろまたログインします" },
	{ "normal", "no rush, whenever you're ready", "急がなくていいですよ、準備できるときはいつでも" },
	{ "normal", "feel free to whisper me if you have questions", "もし質問があったら、気軽に私をささやいてください" },

	-- G. Complex Grammar / Phrasal / Idiomatic
	{ "normal", "if you run out of magicka, use a heavy attack", "もしマジカを使い果たしたら、重攻撃を使ってください" },
	{ "normal", "I'm looking forward to the new update", "新しいアップデートを楽しみにしています" },
	{ "normal", "you'll get used to the mechanics eventually", "結局ギミックに慣れます" },
	{ "normal", "we ended up wiping at 5%", "5%で全滅することになりました" },
	{ "normal", "don't give up, we're getting closer", "諦めないでください、近づいています" },
	{ "normal", "as far as I know, the maintenance ends at noon", "私の知る限り、メンテナンスは正午に終わります" },
	{ "normal", "I'd rather play healer than tank", "タンクよりヒーラーをしたいです" },
	{ "normal", "I'd rather run trials than arenas", "アリーナより試練を周回したいです" },
	{ "normal", "you might as well repair your gear before we start", "私たちが始める前に、いっそ装備を修理するべきです" },
	{ "normal", "can you back me up if they push?", "もし彼らが押したら、私を援護してもらえますか？" },
	{ "normal", "I forgot to pick it up", "それを拾うのを忘れました" },
	{ "normal", "can you look it up?", "それを調べてもらえますか？" },
	{ "normal", "we figured it out eventually", "結局それを理解しました" },
	{ "normal", "tbh I don't think we need 2 tanks", "正直に言うと、タンク2人が必要だと思いません" },
	{ "normal", "imo this dungeon is easier than before", "私の考えでは、このダンジョンは以前より簡単です" },

	-- H. Typos / Elongations / Telegraphic / Run-ons
	{ "normal", "soryyy i dced, coming back now", "ごめんなさい、切断されました、今戻ってきています" },
	{ "normal", "soryyy missed teh interrupt", "ごめんなさい、妨害を逃しました" },
	{ "normal", "plsssss rez teh helar", "ヒーラーを蘇生してください" },
	{ "normal", "plsss wait for me im loading", "私を待ってください、ロードしています" },
	{ "normal", "cant port, stuck in combat lol", "テレポートできません、戦闘状態が解除されません、(笑)" },
	{ "normal", "need rez asap pls", "至急蘇生が必要です" },
	{ "normal", "tyvm for teh carry!", "本当にキャリーありがとう！" },
	{ "normal", "wanna do pledges b4 reset?", "リセットの前に誓約をしたいですか？" },
	{ "normal", "gotta grab pots brb 1m", "ポーションを取ってこなければなりません、1分ほどすぐ戻ります" },
	{ "normal", "brb 3m, gotta grab a drink", "3分ほどすぐ戻ります、飲み物を取ってこなければなりません" },
	{ "normal", "never done vdsr before, any tips?", "以前vDSRをしたことがありません、何かコツはありますか？" },
	{ "normal", "idk where the boss is, omw", "ボスがどこにいるか分かりません、向かっています" },
	{ "normal", "idk where the shrine is, omw", "祠がどこにあるか分かりません、向かっています" },
}

local checks, failures = 0, 0
for _, c in ipairs(cases) do
	T.ResetContext()
	T.SetCyrodiilPriority(c[1] == "cyro")
	local got, stats = T.Translate(c[2])
	checks = checks + 1
	if got ~= c[3] or stats.unknown ~= 0 then
		failures = failures + 1
		print(string.format("FAIL [%s] %s\n  got:  %s (unknown=%d)\n  want: %s", c[1], c[2], got, stats.unknown, c[3]))
	end
end

print(string.format("benchmark eval: %d checks, %d failures", checks, failures))
if failures > 0 then os.exit(1) end
