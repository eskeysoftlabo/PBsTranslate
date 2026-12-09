-- PB's Translate -- Wave 9 (Cycles 76-85) Regression Suite (v1.6.0-dev)
--
-- Locks in structural improvements across Cycles 76-85:
--  76. Phrasal verbs ("call off", "bring up", "get over", "catch up on", "a while" time noun, "guildmate", "raiding")
--  77. Relative adverbs & participial framing ("speaking of", "considering", "judging by/from", "given", "based on", "starting from", "not <V-ing>", "generally/strictly/frankly speaking", "taking everything into account")
--  78. ESO trials & mechanics ("kite healer", "bait", "Lokkestiiz", "Yolnahkriin", "heal through", "ice cage", "abomination", "Taleria", "deluge bubble", "carry <arcane knot>", "blood prison")
--  79. Adjectives + prepositions ("get tired/sick/bored of", "healing output", "normal/vet mode", "just so you know/are aware", "portal order")
--  80. Guild ops & recruitment ("welcome aboard", "guild chat", "fill in dps", "for over 30 days" no extra 間, "inactive", "message/に", "promotion", "keep <trader>", "host" verb)
--  81. Time, schedules & timezones ("8 pm EST", "10 am JST", "4 am UTC", "tomorrow's", "about 10 minutes late", animate "am free -> 空いている", "two weeks straight", "leaderboard")
--  82. Trade, bargaining & crafting ("the best I can do is", "meet in the middle", "throw in", "no tip needed", "on the house", "lowball", "price is firm", "be willing to", "TTC average")
--  83. Conversational reactions ("are you kidding me", "tell me about it", "make total sense", "it happens to the best of us", "count me in for", "totally down for", "pass on", "up to <person>", "fingers crossed <cl>", "knock on wood", "nail" verb)
--  84. Colloquial shorthand & unpunctuated stress ("til -> until", "real quick", "save <run>", "gn everyone" split)
--  85. Ja->En Wave 6 ("クラフトをお願いできますか", "素材は自分で用意します", "代金引換で送ってください", "ギルドに招待してもらえますか", "何時から始まりますか", "少し遅れます", "先に始めていてください", "すぐ追いつきます")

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
	-- Cycle 76
	{ "we had to call off the raid tonight", "今夜レイドを中止しなければなりませんでした" },
	{ "someone brought up a good point about positioning", "誰かが位置取りについていいポイントを話題に出しました" },
	{ "I ran into an old guildmate in Vivec City", "ヴィベク・シティで古いギルドメンバーに出くわしました" },
	{ "it took me a while to catch up on the new story", "新しい物語に追いつくのにしばらくの時間がかかりました" },
	{ "I look forward to raiding with you guys next week", "来週みんなとレイド参加を楽しみにしています" },
	{ "she finally got over the nerf to her main class", "彼女はついに彼女のメインのクラスに弱体化を乗り越えました" },

	-- Cycle 77
	{ "speaking of guilds, are you still recruiting?", "ギルドといえば、まだ募集していますか？" },
	{ "considering the lag, we did really well tonight", "ラグを考えると、今夜本当に上手にしました" },
	{ "judging by his dps, he is probably using Arcanist", "彼のDPSから判断すると、彼はたぶんアルカニストを使っています" },
	{ "given our group dps, we can easily skip that phase", "私たちのグループDPSを考えると、その段階を簡単に飛ばせます" },
	{ "generally speaking, heavy attacks are easier for beginners", "一般的に言って、重攻撃は初心者にはもっと簡単です" },
	{ "strictly speaking, that mechanic is not a one shot", "厳密に言うと、そのギミックは即死攻撃ではありません" },
	{ "frankly speaking, this dungeon is way too long", "率直に言って、このダンジョンははるかに長すぎます" },
	{ "not knowing the mechanics, I walked straight into the AoE", "ギミックを知っていなかったので、まっすぐに範囲攻撃の中に歩きました" },
	{ "starting from next week, raid times will change to 9", "来週から、レイド時間は9に変わります" },
	{ "based on my experience, vCR+0 is easier than vSS", "私の経験に基づくと、vCR+0はvSSより簡単です" },
	{ "taking everything into account, this is the best build", "すべてを考慮すると、これは一番いいビルドです" },

	-- Cycle 78
	{ "kite healer needs to bait the frost drop away from group", "カイトヒーラーはグループから霜ドロップを離れて誘導する必要があります" },
	{ "who is taking the first tomb on Lokkestiiz?", "誰がロクケスティーズに最初の墓を取っていますか？" },
	{ "heal through the ice cage on Yolnahkriin", "ヨルナークリンで氷の檻を回復で耐えてください" },
	{ "kill the abomination before the next portal opens", "次のポータルが開く前に、アボミネーションを倒してください" },
	{ "watch out for the deluge bubble on Taleria", "タレリアで大洪水の泡に気をつけてください" },
	{ "carry the arcane knot to the pad quickly", "床パネルにアルケインの結び目を速く運んでください" },
	{ "block the blood prison in Kyne's Aegis", "カイネのイージスで血の牢獄をブロックしてください" },

	-- Cycle 79
	{ "I am getting tired of farming this dungeon", "このダンジョンを周回することに飽きてきています" },
	{ "I am getting tired of this", "これに飽きてきています" },
	{ "I am pretty confident in my healing output", "回復量でかなり自信があります" },
	{ "this fight is completely different from normal mode", "この戦いはノーマルモードと完全に異なっています" },
	{ "just so you are aware, we are skipping the side bosses", "念のためお伝えしておきますが、サイドボスを飛ばしています" },
	{ "just so you know, we start at 9", "念のため言っておくと、9時に始めます" },
	{ "is everyone aware of the portal order?", "みんなはポータルの順番に気づいていますか？" },

	-- Cycle 80
	{ "welcome aboard! feel free to ask in guild chat if you need anything", "ようこそ！もしあなたに何かが必要だったら、気軽にギルドチャットで聞いてください" },
	{ "we need one fill-in dps for our vSE core group tonight", "今夜vSE固定グループのために補充DPS1人が必要です" },
	{ "members who are inactive for over 30 days may be removed", "30日以上非アクティブなメンバーは削除されるかもしれません" },
	{ "congrats on the promotion to raid lead!", "レイドリーダーへの昇格おめでとう！" },
	{ "we have a 10k weekly sales requirement to keep our trader", "トレーダーを維持するために10k週間売上必要条件を持っています" },

	-- Cycle 81
	{ "raid starts at 8 pm EST, which is 10 am JST", "レイドは午後8時(EST)に始まります、それは午前10時(JST)です" },
	{ "the server goes down for maintenance at 4 am UTC", "サーバーは午前4時(UTC)にメンテナンスのためダウンします" },
	{ "can we reschedule tomorrow's raid to Friday?", "金曜日に明日のレイドを日程変更してもいいですか？" },
	{ "I will be about 10 minutes late tonight, sorry!", "今夜約10分遅れです、ごめんなさい！" },
	{ "I am free on Saturday afternoon if anyone wants to farm", "もし誰かが周回したかったら、土曜日午後に空いています" },
	{ "when does the weekly trial leaderboard reset?", "毎週の試練ランキングはいつリセットしますか？" },
	{ "we have been progging this boss for two weeks straight", "2週間連続でこのボスを攻略練習しています" },

	-- Cycle 82
	{ "the best I can do is 250k for all of them", "出せる上限は彼らのすべての用の250kです" },
	{ "can we meet in the middle at 275k?", "275kで間を取ってもいいですか？" },
	{ "if you buy all 10, I will throw in 2 extra for free", "もしすべての10を買ったら、私は余分×2を無料でおまけで付けます" },
	{ "no tip needed, it is on the house for guildies", "チップ不要です、それはギルドメンバーには無料サービスです" },
	{ "please do not lowball me, price is firm", "私を安く買い叩かないでください、値下げ不可です" },
	{ "I am willing to pay slightly above TTC average", "喜んでわずかにTTC平均価格の上で払います" },

	-- Cycle 83
	{ "are you kidding me, the boss reset at 1%!", "冗談でしょ、ボスリセットは1%です！" },
	{ "tell me about it, I spent 5 hours farming that ring", "本当それですよね、その指輪を集めるのに、5時間使いました" },
	{ "that makes total sense now, thanks for explaining", "今それは完全に納得がいきます、説明してくれてありがとう" },
	{ "it happens to the best of us, do not worry about it", "誰にでもあることです、それについて心配しないでください" },
	{ "count me in for tonight's raid!", "今夜のレイドに私も入れてください！" },
	{ "I am totally down for some vet pledges", "ベテランの誓いに乗り気です" },
	{ "I will pass on this one, I already have all the gear", "これを見送ります、もうすべての装備を持っています" },
	{ "it is completely up to you guys", "それは完全にみんな次第です" },
	{ "fingers crossed we get the no death tonight!", "うまくいきますように、今夜ノーデスを手に入れます！" },
	{ "you nailed that mechanic on your first try!", "最初の挑戦でそのギミックを完璧にこなしました！" },

	-- Cycle 84
	{ "pls dont pull til everyone is ready", "みんなが準備できるまで、引かないでください" },
	{ "you saved the run!", "周回を救いました！" },
	{ "we gotta burn the boss fast bc adds r spawning", "雑魚が湧いているので、速くボスに火力を集中しなければなりません" },
	{ "tbh imo arcanist is still the easiest class", "正直に言うと、私の考えでは、アルカニストはまだ一番簡単なクラスです" },
}

for _, c in ipairs(CASES) do
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
end

-- Cycle 85: Ja -> En outgoing chat (Wave 6)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "クラフトをお願いできますか？", "could you craft something for me?" },
	{ "素材は自分で用意します", "I have my own mats" },
	{ "代金引換で送ってください", "please send it via COD" },
	{ "もう少し安くなりますか？", "could you go a bit lower?" },
	{ "ギルドに招待してもらえますか？", "could you invite me to the guild?" },
	{ "空きはありますか？", "is there an open spot?" },
	{ "何時から始まりますか？", "what time does it start?" },
	{ "少し遅れます、すみません", "I'll be a bit late, sorry" },
	{ "先に始めていてください", "go ahead and start without me" },
	{ "すぐ追いつきます", "I'll catch up right away" },
	{ "もう1回説明してもらえますか？", "could you explain that one more time?" },
	{ "楽しかったです、また遊んでください", "it was fun, let's play again sometime" },
}

for _, c in ipairs(JA_CASES) do
	local got = T.TranslateJaToEn(c[1])
	check(c[1], got, c[2])
end

print(string.format("wave9_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
