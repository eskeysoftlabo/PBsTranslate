-- PB's Translate -- Wave 2 (Cycles 11-22) Regression Suite (v1.6.0-dev)
--
-- Locks in representative structural and domain improvements across Cycles 11-22:
--  11. Relative clauses (whose, stranded preps, passive participles, everyone/everything/the one)
--  12. Comparisons, quantifiers, correlatives & "one" pronoun
--  13. Invariant past verbs (3sg & coordinated), get-passive & perception/causative
--  14. High-end ESO Trial / HM / Trifecta mechanics & "as soon as" / "remember to"
--  15. Housing, Antiquities, Infinite Archive (arc N) & Events
--  16. Guild management, raid roster, Discord, voice chat & scheduling
--  17. Polite requests ("would you mind"), "it seems/feels like", "had better", "happen to"
--  18. Bugs, lag, addons, console/PC tech chat & "try <V-ing>"
--  19. Complex negation, tag questions, "what if", "how come", "no longer", "not that <adj>"
--  20. MMO slang, memes & banter
--  21. Trade negotiation, auctions, crown exchange ratios (1800:1 / 1:1) & scam warnings
--  22. Multi-clause real-world chaos (", and ...", ", otherwise ...")

dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/engine.lua")
local T = LoadEngine()

local passed, failed = 0, 0
local function check(label, got, want)
	if got == want then
		passed = passed + 1
	else
		failed = failed + 1
		print(string.format("FAIL %-48s\n  got = %s\n  want= %s", label, tostring(got), tostring(want)))
	end
end

local CASES = {
	-- Cycle 11: Relative clauses & stranded prepositions
	{ "the set I was talking about drops in vRG", "私が話していたセットはvRGにドロップします" },
	{ "the player whose guild we joined is online", "私たちがギルドに参加したプレイヤーはオンラインです" },
	{ "this is the dungeon where the lead drops", "これは手がかりがドロップするダンジョンです" },
	{ "that is the place where we met last time", "それは私たちが前回会った場所です" },
	{ "the day when the new patch drops is Monday", "新しいパッチが配信される日は月曜日です" },
	{ "everything we need is in the guild bank", "私たちに必要なすべてはギルド銀行にあります" },
	{ "everyone who cleared hm got the title", "ハードモードをクリアした全員は称号を手に入れました" },
	{ "the gear sold on that trader is overpriced", "そのトレーダーで売られている装備は割高です" },
	{ "he is the one who taught me this trial", "彼は私にこの試練を教えた人です" },
	{ "PlayerName123 is tanking the main boss while ZqxvHealer heals", "ZqxvHealerが回復する間に、PlayerName123はメインのボスをタンクをしています" },

	-- Cycle 12: Comparisons, quantifiers & "one" pronoun
	{ "this build is much better than my old one", "このビルドは私の古いものよりずっといいです" },
	{ "this mount is just as fast as that one", "このマウントはちょうどそれと同じくらい速いです" },
	{ "bring as many potions as possible", "できるだけたくさんのポーションを持ってきてください" },
	{ "we need as much dps as possible here", "ここでできるだけ多くのDPSが必要です" },
	{ "she is by far the strongest healer in our guild", "彼女は私たちのギルドで断トツで一番強いヒーラーです" },
	{ "half of my gear is still purple", "私の装備の半分はまだ紫です" },
	{ "this set is nowhere near as good as relequen", "このセットはまったくレレクエンと同じくらいよくないです" },
	{ "the second boss is even harder than the first one", "2番目のボスは最初のものよりさらに難しいです" },
	{ "it is getting harder and harder to find a tank", "それはどんどん難しくなっています" },

	-- Cycle 13: Invariant past verbs, perception & coordinated tenses
	{ "she hit the boss with her ultimate", "彼女は彼女のアルティメットでボスを叩きました" },
	{ "he let me borrow 50k gold", "彼は私に50kゴールドを借りさせました" },
	{ "he put the gear in the guild bank", "彼はギルド銀行に装備を置きました" },
	{ "my internet cut out mid fight", "私のインターネットは戦闘中に途切れました" },
	{ "he quit the group without saying anything", "彼は何かを言わずにグループをやめました" },
	{ "I panicked and hit the wrong key", "パニックになって、間違ったキーを押しました" },
	{ "she joined the group and readied up immediately", "彼女はグループに参加して、すぐに準備完了にしました" },
	{ "they pulled the boss and died in 5 seconds", "彼らはボスを釣って、5秒後に死にました" },
	{ "this addon helps me track my buffs", "このアドオンは私が私のバフを追跡するのを手伝います" },

	-- Cycle 14: High-end ESO trials, HM & trifectas
	{ "heal the ice tomb right now!", "今すぐ氷の墓を回復してください！" },
	{ "remember to block cast during execute phase", "忘れずに低体力時のとどめフェーズの間ブロック詠唱してください" },
	{ "do not bar swap while channeling that beam", "その光線をチャネリングしている間に、バースワップしないでください" },
	{ "we are going for trifecta tonight, no death and speed run", "今夜トリフェクタを狙っています、ノーデスとスピードラン" },
	{ "watch your curse timer and take it to the edge", "あなたの呪いタイマーを見てください、端にそれを取ってください" },
	{ "use major slayer on the burn phase", "集中攻撃フェーズで強勇殺を使ってください" },
	{ "horn is up in 5 seconds, hold ults", "角笛は5秒後に発動しています、アルティメットを温存してください" },
	{ "do not overlap the lightning circles!", "雷円を重ねないでください！" },
	{ "bash the caster add in the corner!", "角でキャスター雑魚を妨害してください！" },
	{ "save your stamina for the block check", "ブロックチェックのためにスタミナを温存してください" },

	-- Cycle 15: Housing, Antiquities, IA & Events
	{ "do you have all the attunable crafting stations in your guild hall?", "ギルドホールですべての調和可能なクラフト台を持っていますか？" },
	{ "which patron decks are best in Tales of Tribute?", "どのパトロンデッキが賛辞の物語で一番いいですか？" },
	{ "watch out for the marauder in arc 2!", "アーク2で略奪者に気をつけてください！" },
	{ "I am farming archival fortunes for the style pages", "スタイルページのためにアーカイブの富を周回しています" },
	{ "where do I dig up this mythic lead?", "どこでこの神話アイテムの手がかりを掘り出しますか？" },
	{ "how many seals of endeavor do I need for a radiant apex mount?", "ラディアントアペックスマウントのためにいくつの努力の証が必要ですか？" },
	{ "what chest motif are you wearing?", "どんな胴スタイルを装備していますか？" },
	{ "how do I hide my helmet in the outfit station?", "外見変更台でどうやって兜を隠しますか？" },
	{ "I hit the furnishing limit in my house", "家で家具上限に達します" },
	{ "can I place a storage coffer in my inn room?", "宿屋の部屋に保管箱を置いてもいいですか？" },

	-- Cycle 16: Guild management, raid roster & Discord
	{ "sign ups for Friday raid are open in discord", "金曜日レイド用の参加登録はDiscordで空いています" },
	{ "we need a sub for our main tank tonight", "今夜メインタンクのために代理が必要です" },
	{ "can someone fill for our core group at 8pm EST?", "誰か、8pmESTで私たちの固定グループの代理を務めてもらえますか？" },
	{ "everyone hop in voice chat before we pull", "私たちが引く前に、みんな、ボイスチャットに入ってください" },
	{ "can you turn on push to talk? there is an echo", "プッシュトゥトークをつけてもらえますか？エコーがあります" },
	{ "check the pinned message for the gear requirements", "装備必要条件のためにピン留めメッセージを確認してください" },
	{ "the server goes down for maintenance in 15 minutes", "サーバーは15分後にメンテナンスのためダウンします" },
	{ "how long is maintenance supposed to last?", "メンテナンスはどのくらい続くことになっていますか？" },

	-- Cycle 17: Polite requests, opinions & conversational nuance
	{ "would you mind sharing the quest?", "クエストを共有してもらえますか？" },
	{ "we had better wait for the tank", "タンクを待つべきです" },
	{ "it seems like the server is lagging again", "サーバーはまたラグっているみたいです" },
	{ "it feels like the drop rate was nerfed", "ドロップ率は弱体化された気がします" },
	{ "do you happen to have a spare potion?", "もしかして予備のポーションを持っていますか？" },
	{ "by any chance, do you need this ring?", "もしかして、この指輪が必要ですか？" },
	{ "not necessarily, it depends on the group", "必ずしもそうとは限りません、それはグループによります" },
	{ "as far as I can tell, the bug is fixed", "見たところ、バグは直されています" },
	{ "I see your point, but I prefer light armor", "言いたいことは分かります、私は軽装を好みます" },
	{ "that makes sense now, thanks for explaining", "今ようやく納得しました、説明してくれてありがとう" },
	{ "speaking of which, did you finish your dailies?", "そういえば、デイリーを終わらせましたか？" },

	-- Cycle 18: Tech, bugs, crashes & addons
	{ "I keep getting lua errors after the update", "アップデートの後でLuaエラーをもらい続けます" },
	{ "turn off outdated addons if your game is crashing", "もしあなたのゲームが落ちていたら、古いアドオンを消してください" },
	{ "the queue is bugged again, we need to requeue", "キューはまたバグっています、再キューする必要があります" },
	{ "server rolled back and I lost my drop!", "サーバーはロールバックして、ドロップを失くしました！" },
	{ "the game froze on the loading screen, restarting now", "ゲームはロード画面でフリーズしました、今再起動しています" },
	{ "can you check your settings? combat text is turned off", "設定を確認してもらえますか？戦闘テキストは消されています" },
	{ "my inventory is completely full, need to vendor some junk", "私のインベントリは完全にいっぱいです、がらくたを店売りする必要があります" },
	{ "my bank is full too, I need more bag space", "私の銀行はいっぱいです、もっとバッグ容量が必要です" },
	{ "my screen went black for two seconds", "私の画面は2秒間真っ暗になりました" },
	{ "restarting my router, be back in 3 mins", "私のルーターを再起動しています、3分後に戻ります" },

	-- Cycle 19: Negation, tag questions, what if & how come
	{ "what if we try two tanks instead?", "もし私たちがタンク2人を代わりに試したらどうですか？" },
	{ "what if the healer dies during execute?", "もしヒーラーが処刑フェーズの間死んだらどうですか？" },
	{ "how come nobody joined yet?", "どうして誰もまだ参加しませんでしたか？" },
	{ "how come this set is so expensive?", "どうしてこのセットはとても高いですか？" },
	{ "you already cleared vSS, didn't you?", "もうvSSをクリアしました、ですよね？" },
	{ "the patch drops tomorrow, doesn't it?", "明日パッチは配信されます、ですよね？" },
	{ "we are starting at 8pm, aren't we?", "8pmで始めています、ですよね？" },
	{ "it is not that hard, is it?", "それはそれほど難しくないです、ですよね？" },
	{ "hardly anyone plays battlegrounds at this hour", "ほとんど誰もこの時間にバトルグラウンドを遊びません" },
	{ "there is nothing wrong with your dps", "あなたのDPSに問題はありません" },
	{ "no longer need a tank, we are full", "もうタンクが必要ではありません、私たちはいっぱいです" },

	-- Cycle 20: MMO slang, memes & banter
	{ "this group is super chill, love the vibe", "このグループはとてものんびりです、雰囲気が大好きです" },
	{ "fr this dungeon takes forever", "マジで、このダンジョンはとても長い時間がかかります" },
	{ "we can cheese this boss by stacking in the corner", "角に固まることでこのボスをハメ技で倒せます" },
	{ "this boss is a total bullet sponge", "このボスは完全な無駄に硬い敵です" },
	{ "let him cook, his build is actually insane", "彼のやり方に任せてみよう、彼のビルドは実は正気じゃないです" },

	-- Cycle 21: Trade negotiation, auctions & crown exchange
	{ "buying crown crates 1500:1", "クラウン箱をレート1500:1で買っています" },
	{ "WTB 5000 crowns at 1800:1, using a verified broker", "5000個のクラウンをレート1800:1で買います、公認仲介人を使っています" },
	{ "watch out, that player is a known scammer in zone chat", "気をつけて、そのプレイヤーはゾーンチャットで有名な詐欺師です" },
	{ "starting bid is 50k, minimum increment is 10k", "開始入札額は50kです、最小の入札単位は10kです" },
	{ "buyout price for this motif is 300k", "このスタイル用の即決価格は300kです" },
	{ "thanks for the smooth trade, pleasure doing business!", "スムーズな取引ありがとう、お取引ありがとうございました！" },
	{ "prices have been dropping since the anniversary event started", "アニバーサリーイベントが始まったので、値段が下がっています" },

	-- Cycle 22: Multi-clause real-world chaos
	{ "the set I was talking about drops in vRG, and it is by far the best set for magdps",
	  "私が話していたセットはvRGにドロップします、そして、それは断トツでマジカDPS用の一番いいセットです" },
	{ "do not bar swap while channeling that beam, and remember to block cast during execute phase",
	  "その光線をチャネリングしている間に、バースワップしないでください、そして、忘れずに低体力時のとどめフェーズの間ブロック詠唱してください" },
	{ "it feels like the drop rate was nerfed last patch, prices have been dropping ever since",
	  "ドロップ率は前回のパッチで弱体化された気がします、値段がそれ以来ずっと下がっています" },
	{ "no longer need a tank, we are full now sry, better luck next time!",
	  "もうタンクが必要ではありません、今私たちはいっぱいです、ごめんなさい、次はうまくいくといいですね！" },
	{ "wtb 100x Dreugh Wax 28k ea or 2.7m for all, wts 5000 crowns at 1800:1 pmo",
	  "100個のドレウグのワックスを1個28kまたは合計2.7mで買います、5000個のクラウンをレート1800:1で売ります、希望価格をささやいてください" },
}

for _, c in ipairs(CASES) do
	T.SetCyrodiilPriority(false)
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
end

print(string.format("wave2 eval: %d checks, %d failures", passed + failed, failed))
if failed > 0 then os.exit(1) end
