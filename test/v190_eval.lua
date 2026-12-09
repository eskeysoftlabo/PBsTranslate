-- PB's Translate 1.9.0 regression suite: readings that generalise across chat lines.
--   * chat spellings read by the next word: ur doing -> you are, ill be -> I will, wb, -> welcome back
--   * a bare count after "in" is minutes (seconds for a pull countdown)
--   * -ing nouns after be read as the verb (I'm cooking dinner)
--   * wishes (have a great day, have fun in <place>) and be + adjective commands (be nice to)

dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/engine.lua")
local T = LoadEngine()

local passed, failed = 0, 0
local function check(input, want, cyro)
	T.SetCyrodiilPriority(cyro == true)
	local got = T.Translate(input)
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
	-- chat spellings
	{ "wat r u doing", "何をしていますか" },
	{ "ur gear is bad", "あなたの装備は悪いです" },
	{ "any wb?", "ワールドボスはいますか？" },
	{ "I feel ill today", "今日具合が悪いです" },
	{ "ill tank", "タンクをします" },
	-- bare counts
	{ "ill b there in 5", "5分後にそこにいます" },
	{ "back in 10", "10分後に戻ります" },
	{ "we start in five, port to the leader", "5分後に始めます、リーダーにテレポートしてください" },
	-- -ing after be
	{ "I'm cooking dinner", "夕ごはんを料理しています" },
	{ "my cooking is bad", "私の料理は悪いです" },
	{ "Can someone make me level 10 training gear for my new alt?", "誰か、私に私の新しいサブキャラ用のレベル10訓練装備を作ってもらえますか？" },
	-- wishes and commands
	{ "happy birthday, have a great day", "誕生日おめでとう、よい一日を" },
	{ "have fun in the trial!", "試練で楽しんでください！" },
	{ "please be nice to new players", "新しいプレイヤーに優しくしてください" },
	{ "be quiet", "静かにしてください" },
	{ "dont be late", "遅れないでください" },
	{ "I will be late", "遅れます" },
	-- cycle 2: commands to someone, requests asked as questions, everyday gaps
	{ "someone res her", "誰か、彼女を蘇生してください" },
	{ "someone kills the boss", "誰かがボスを倒します" },
	{ "someone res her?", "誰か、彼女を蘇生してもらえますか？" },
	{ "everyone stack on me?", "みんな、私のところに固まってもらえますか？" },
	{ "is that price negotiable?", "その値段は交渉可能ですか？" },
	{ "my cat knocked over my drink", "私の猫は私の飲み物を倒しました" },
	{ "see you all tomorrow", "みんな、また明日" },
	{ "two nightblades are stalking the group", "ナイトブレード×2がグループを付け狙っています" },
	{ "stop running in alone, you keep dying", "一人で突っ込まないでください、死に続けます" },
	{ "my dog wants to go for a walk, back soon", "私の犬は散歩に行きたいです、すぐ戻ります" },
	{ "Stay close to the tank so you get the shield", "盾を手に入れるように、タンクの近くにいてください" },
	{ "We tried that boss five times yesterday, but we couldn't get past the second phase.", "昨日私たちはそのボスを5回試しました、私たちは2番目の段階を突破できませんでした。" },
	{ "go left at the first split, the right side is a dead end", "最初の分かれ道に左に行ってください、右側は行き止まりです" },
	-- cycle 3: online, minutes after afk/brb, mind frames, mean, clauses around a PvP call
	{ "I'll be on later tonight", "今夜遅くにログインします" },
	{ "ill be on tomorrow", "明日ログインします" },
	{ "they are on the door", "彼らは扉にいます" },
	{ "brb 10", "10分ほどすぐ戻ります" },
	{ "would you mind waiting for me at the door?", "扉で私を待ってもらえますか？" },
	{ "what does the purple icon on the map mean?", "マップの紫アイコンはどういう意味ですか？" },
	{ "the tank left halfway through and we had to wait", "タンクは途中で出て、待たなければなりませんでした" },
	{ "I'm free tonight if anyone needs a tank", "もし誰かにタンクが必要だったら、今夜空いています" },
	-- cycle 4: intransitive/transitive partners, chat replies, compounds, back to <place>
	{ "use the portal when it opens", "それが開いたら、ポータルを使ってください" },
	{ "tank, can you move the boss to the wall?", "タンク、壁にボスを動かしてもらえますか？" },
	{ "the event starts in ten minutes at the guild house", "イベントは10分後にギルドハウスで始まります" },
	{ "how's your day going so far?", "今日はどうですか？" },
	{ "that sounds like a lot of fun", "とても楽しそうですね" },
	{ "looking for a healer for our vet run tonight", "今夜私たちのベテラン周回のためにヒーラーを探しています" },
	{ "I'm looking to buy a mount, any offers?", "私はマウントを買いたいです、オファーはありますか？" },
	{ "the bridge is blocked, go around", "橋はブロックされています、回り込んでください" },
	{ "can I play this game solo?", "このゲームをソロでプレイしてもいいですか？" },
	{ "I fixed it", "それを直しました" },
	{ "welcome back to the guild", "ギルドへおかえりなさい" },
	{ "everyone back to the flag", "みんな、旗に戻ってください" },
	-- cycle 5: thanks again, impersonal it, can't wait for, add on the left, stranded preposition
	{ "thanks again for the help earlier", "さっきは助けてくれて改めてありがとう" },
	{ "it's raining so hard here today", "今日ここですごく強く雨が降っています" },
	{ "can't wait for the new update next week", "来週新しいアップデートが待ちきれません" },
	{ "the add on the left needs to die first", "先に左の雑魚は死ぬ必要があります" },
	{ "which zone should I go to next?", "どのゾーンに次に行くべきですか？" },
	{ "which guild are you in?", "どのギルドにいますか？" },
	-- cycle 6: try V-ing, how to, need to be, need X for Y, split phrasal in a gerund
	{ "try logging out and back in", "ログアウトして再ログインしてみてください" },
	{ "have you tried turning it off?", "それを消してみましたか？" },
	{ "I'm still learning how to tank", "まだタンクの仕方を学んでいます" },
	{ "can you teach me how to heal?", "回復の仕方を教えてもらえますか？" },
	{ "who is leading the raid?", "誰がレイドを率いていますか？" },
	{ "I'm saving up for a house", "家のために貯金しています" },
	{ "can you send me the gear when you get a chance?", "時間があるときに私に装備を送ってもらえますか？" },
	{ "what level do you need to be for veteran dungeons?", "ベテランダンジョンにはどんなレベルが必要ですか？" },
	{ "you need gold for repairs", "修理にはゴールドが必要です" },
	{ "you need to be careful", "慎重にする必要があります" },
	{ "you need to be faster", "もっと速くする必要があります" },
	{ "you need to be there", "そこにいる必要があります" },
	{ "you don't need to be good", "よくなくてもいいです" },
	{ "you don't need to be an expert to join us", "私たちに参加するには、上級者である必要はありません" },
	{ "you need to be in a guild to use the trader", "トレーダーを使うには、ギルドにいる必要があります" },
	{ "let me check", "確認させてください" },
	{ "let me think", "考えさせてください" },
	{ "hey, are you still on?", "やあ、まだオンラインですか？" },
	{ "is the event still on?", "イベントはまだ有効ですか？" },
	{ "that boss hits really hard", "そのボスは本当に攻撃が痛いです" },
	{ "I'm trying so hard", "すごく頑張っています" },
	{ "lead the way", "案内してください" },
	-- cycle 7: have you V-ed, yet in questions, released things, comparatives, price, expressions
	{ "have you finished?", "終わらせましたか？" },
	{ "have you eaten?", "食べましたか？" },
	{ "did they fix the bug yet?", "彼らはもうバグを直しましたか？" },
	{ "the patch notes are out", "パッチノートは出ました" },
	{ "is the new chapter out yet?", "新しいチャプターはもう出ましたか？" },
	{ "he has come back", "彼は戻ってきました" },
	{ "I have become stronger", "強くなりました" },
	{ "that set is way better now", "今そのセットはずっといいです" },
	{ "it's a lot better now", "今それはずっといいです" },
	{ "how much are you selling it for?", "いくらでそれを売っていますか？" },
	{ "deal, sending the gold now", "取引成立です、今ゴールドを送っています" },
	{ "it was nice playing with you", "一緒に遊べて楽しかったです" },
	{ "just play what you enjoy", "楽しめるものを遊べばいいですよ" },
	{ "I'm on most weekends", "たいてい週末にオンラインです" },
	{ "is the event still on?", "イベントはまだ有効ですか？" },
	{ "I need a bit more time", "もう少しの時間が必要です" },
	{ "finally got it after 50 runs", "ついに50周の後でそれを手に入れました" },
	-- cycle 8: right now / just in let's / then at the end / everyday replies
	{ "where are you right now?", "今あなたはどこにいますか？" },
	{ "do it right now", "今すぐそれをしてください" },
	{ "let's just go without a healer", "とりあえずヒーラーなしで行きましょう" },
	{ "I'll heal then", "じゃあ回復します" },
	{ "should we find another one?", "他を探すべきですか？" },
	{ "it was pretty good, thanks", "なかなか良かったです、ありがとう" },
	{ "that's what I thought", "やっぱりそうですよね" },
	{ "I'm not sure what you mean", "どういう意味か分かりません" },
}
for _, c in ipairs(CASES) do check(c[1], c[2], c[3]) end

print(("v1.9.0 eval: %d checks, %d failures"):format(passed + failed, failed))
if failed > 0 then os.exit(1) end
