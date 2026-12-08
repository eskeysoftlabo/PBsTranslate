-- Wave 13 evaluation suite (Cycles 116-125):
--  116. Emotion/attitude adjectives + prep/inf ("sorry to hear", "excited to <V>", "work around", "overland", "fill in", "disconnect")
--  117. Comparisons, preferences & modals ("would rather", "prefer ... over/to", "as good as gold", "had better <noun/verb>", "nowhere near as <adj> as <cl>")
--  118. ESO housing, fashion & storage ("can/to parse", "looks cool -> かっこよさそうです", "bank space", "grand master crafting station", "mount speed", "PvE and PvP builds", "manor", "dining room")
--  119. Dailies, zone events & guilds ("there is a dragon up", "Morthal", "time breaches", "delve boss", "zone story quest", "daily world boss quest", "tag")
--  120. SVOC & state-change verbs ("leave <O> alone", "consider <O1> <O2>", "turn <A> into <B>", "sorry to keep you waiting", "almost anything")
--  121. Conditionals & concessions ("no matter how <adj/adv> <cl>", "no matter what <N> <cl>", "however <adj/adv> <cl>", "even if it means <V-ing>", "whether <cl> or <X>", "whatever happens")
--  122-124. Online troubleshooting, etiquette & daily chat ("happen to <V>" guard, "give me <time>", "right as", "queue popped", "busy" adj alt, "reboot", "stay hydrated", "happens to the best of us")
--  125. Ja -> En outgoing chat (Wave 10)

dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/engine.lua")
local T = LoadEngine()

local passed, failed = 0, 0
local function check(input, got, want)
	if got == want then
		passed = passed + 1
	else
		failed = failed + 1
		io.stderr:write(string.format("FAIL: %s\n  got:  %s\n  want: %s\n", input, tostring(got), tostring(want)))
	end
end

local CASES = {
	-- Cycle 116: Emotion/attitude adjectives + prep/inf
	{ "I am so proud of our guild for clearing vDSR hard mode", "vDSRハードモードをクリアすることで私たちのギルドをとても誇りに思っています" },
	{ "Are you familiar with the mechanics in Sunspire?", "サンスパイアでギミックに詳しいですか？" },
	{ "The veteran version is completely different from normal", "ベテランバージョンはノーマルと完全に異なっています" },
	{ "I am fully aware of the bug, we just have to work around it", "私はバグに十分に気づいています、私たちはちょうどそれをうまく回避しなければなりません" },
	{ "I am glad to hear that your ping is fixed", "あなたのPingが直されていると聞いて嬉しいです" },
	{ "I am sorry to hear about your disconnect", "あなたの切断について聞いて残念です" },
	{ "We are excited to try the new trial next week", "私たちは来週新しい試練を試すのを楽しみにしています" },
	{ "I am a bit jealous of your RNG right now", "今すぐあなたの運が少しうらやましいです" },
	{ "I am not fond of farming overland bosses alone", "フィールドボスを一人で周回することが好きではありません" },
	{ "He is responsible for calling out the portals", "彼はポータルをコールすることに責任があります" },

	-- Cycle 117: Comparisons, preferences & modals
	{ "I would rather wipe ten times than kick a new player", "新しいプレイヤーをキックするより10回全滅する方がいいです" },
	{ "I prefer healing over tanking in trials", "試練でタンクをすることより回復の方が好きです" },
	{ "Most players prefer Coral Riptide to Bahsei now", "今ほとんどのプレイヤーがバーセイよりサンゴの激流の方が好きです" },
	{ "This set is as good as gold in hard mode", "このセットはハードモードで非常に価値が高いです" },
	{ "That motif is not worth 300k gold", "そのスタイルは300kゴールドの価値はありません" },
	{ "You had better not pull before the tank is ready", "タンクが準備できる前に、引くべきではありません" },
	{ "We had better repair before the next boss", "次のボスの前に修理するべきです" },
	{ "I might as well do my crafting writs while we wait", "待つ間に、いっそクラフト依頼をするべきです" },
	{ "It is nowhere near as hard as people say", "それは全く人々が言うほど難しくないです" },

	-- Cycle 118: ESO housing, fashion & storage
	{ "Our guild hall has every attunable crafting station and a transmute station", "私たちのギルドホールはすべての調和可能なクラフト台と変性台を持っています" },
	{ "You can parse on the 21m trial dummy in my primary residence", "21m試練用ダミーで私の本宅で火力を計測できます" },
	{ "You are allowed to parse in the guild hall anytime", "ギルドホールで火力を計測することを許可されています、いつでもどうぞ" },
	{ "What personality are you using? It looks super cool", "どんな性格を使っていますか？それはかっこよさそうです" },
	{ "Do not forget to train your mount speed at the stablemaster every day", "毎日厩舎長であなたの騎乗速度を訓練するのを忘れないでください" },
	{ "My bag space and bank space are completely full again", "私のバッグ容量と銀行容量はまた完全にいっぱいです" },
	{ "Can someone craft a purple furnishing for my dining room?", "誰か、私のダイニングルームのために紫家具をクラフトしてもらえますか？" },
	{ "I just bought a grand master crafting station with writ vouchers", "さっき依頼達成証でグランドマスタークラフト台を買いました" },
	{ "I ran out of furnishing slots in my manor", "邸宅で家具枠を使い果たしました" },
	{ "The armory station lets you swap between your PvE and PvP builds instantly", "武装台はあなたのPvEとPvPビルドの間であなたを即座に切り替えさせます" },

	-- Cycle 119: Dailies, zone events & guilds
	{ "Can someone share the daily world boss quest in High Isle?", "誰か、ハイアイルでデイリーワールドボスクエストを共有してもらえますか？" },
	{ "There is a dragon up at the northern shrine, need more people!", "ドラゴンは北の祠で湧いています、もっと人々が必要です！" },
	{ "Harrowstorm up near Morthal, teleport to me if you need it", "モーサルでハロウストームが湧いています、もしあなたにそれが必要だったら、私にテレポートしてください" },
	{ "I am still hunting skyshards and lorebooks to max out Mages Guild", "まだ魔術師ギルドを最大まで上げるためにスカイシャードと伝承本を狩っています" },
	{ "Do you need Thieves Guild and Dark Brotherhood for the achievement?", "実績のために盗賊ギルドと闇の一党が必要ですか？" },
	{ "Let's clear this public dungeon for the group event skill point", "グループイベントスキルポイントのためにこのパブリックダンジョンをクリアしましょう" },
	{ "I finally finished the zone story quest in Necrom", "ついにネクロムでゾーンストーリークエストを終わらせました" },
	{ "Can anyone help with this delve boss? It keeps healing back to full", "誰か、この洞窟ボスを手伝ってもらえますか？それは満タンに回復し続けます" },

	-- Cycle 120: SVOC & state-change verbs
	{ "Sorry to keep you waiting!", "お待たせしてすみません！" },
	{ "Leave the side bosses alone for now", "サイドボスをとりあえずそのままにしておいてください" },
	{ "I find this rotation much easier on a warden", "ワーデンでこのスキル回しはずっと簡単だと分かります" },
	{ "Most players consider vDSR the hardest trial in the game", "ほとんどのプレイヤーがゲームでvDSRを一番難しい試練だとみなします" },
	{ "This lag is driving me crazy tonight", "今夜このラグは私をおかしくさせています" },
	{ "You can turn those writ vouchers into gold", "ゴールドにそれらの依頼達成証を変えられます" },
	{ "It took me a while to get used to light attack weaving", "軽攻撃を挟む操作に慣れるのにしばらくの時間がかかりました" },
	{ "That set makes solo arenas super easy", "そのセットはソロアリーナをとても簡単にします" },
	{ "Please leave the chest open for the rest of the group", "グループの残りのために宝箱を空いているままにしておいてください" },
	{ "We turned a wipe into a clean recovery", "きれいな回復に全滅を変えました" },

	-- Cycle 121: Conditionals & concessions
	{ "What if we swap two dps to arc for more cleave?", "もし私たちがアルカニストにもっと範囲巻き込み攻撃のためにDPS2人を切り替えたらどうですか？" },
	{ "We are finishing this trial tonight, even if it means staying up late", "今夜この試練を終わらせています、たとえ夜更かしすることになるとしても" },
	{ "No matter how hard we try, the boss still bugs out on phase 2", "どれほど一生懸命私たちが試しても、ボスはまだフェーズ2でバグります" },
	{ "No matter what class you play, you are welcome in this guild", "どんなクラスをあなたが遊んでも、このギルドで歓迎です" },
	{ "No matter who is tanking, remember to stack behind the boss", "誰がタンクをしていても、忘れずにボスの後ろで固まってください" },
	{ "Whether we clear tonight or next week, we are learning a lot", "今夜私たちがクリアしても来週でも、たくさん学んでいます" },
	{ "Stack on the healer, otherwise you will die to the raid wide AoE", "ヒーラーに固まってください、そうでなければ、レイド全体の範囲攻撃に死にます" },
	{ "Bring extra soul gems in case someone misses a mechanic", "誰かがギミックを逃す場合に備えて、追加の魂石を持ってきてください" },
	{ "He talks as if he has cleared every hard mode in the game", "まるで彼がゲームですべてのハードモードをクリアしたかのように、彼は話します" },
	{ "However long it takes, we will get that clear together", "どれほど長くかかっても、そのクリアを一緒に手に入れます" },

	-- Cycles 122-124: Troubleshooting, etiquette & daily chat
	{ "Sorry for the wait, my game crashed to desktop right as the queue popped", "お待たせしてごめんなさい、キューがマッチしたちょうどそのときに、私のゲームはデスクトップに強制終了しました" },
	{ "No hard feelings, lag spikes happen to everyone", "悪く思わないで、ラグスパイクはみんなに起こります" },
	{ "Don't sweat it, we still got the no death and speed run!", "気にしないで、まだノーデスとスピードランを手に入れました！" },
	{ "Can we kick the fake healer? Nobody is getting any heals", "ヒーラー役を偽ったプレイヤーをキックしてもいいですか？誰も回復を手に入れていません" },
	{ "What time zone are you in? I'm trying to plan our weekend runs", "どんなタイムゾーンにいますか？私たちの週末周回を計画しようとしています" },
	{ "Remember to stay hydrated during long prog nights!", "忘れずに長い攻略練習の日の間しっかり水分補給してください！" },
	{ "All good, happens to the best of us", "大丈夫です、誰にでもあることですよ" },
	{ "My controller battery died mid fight, give me 30 seconds!", "私のコントローラー電池は戦闘中に切れました、30秒ください！" },
}

for _, c in ipairs(CASES) do
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
end

-- Cycle 125: Ja -> En outgoing chat (Wave 10)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "ギルドホールに試練用ダミーはありますか？", "do you have a trial dummy in the guild hall?" },
	{ "バッグも銀行もいっぱいです", "both my bag and bank are full" },
	{ "デイリーのワールドボスクエストを共有してもらえますか？", "could you share daily world boss quest?" },
	{ "ごめんなさい、ゲームが強制終了しました", "sorry, my game crashed" },
	{ "お待たせしてすみません、今戻りました", "sorry to keep you waiting, just got back" },
	{ "気にしないでください、誰にでもあることですよ", "no worries, happens to the best of us" },
	{ "コントローラーの電池が切れました、30秒ください！", "my controller battery died, give me 30 seconds" },
	{ "ブルースクリーンが出たのでPCを再起動しています、キックしないでください！", "got a blue screen, restarting my PC, please don't kick me" },
	{ "来週の新しい試練が楽しみです", "I'm excited for the new trial next week" },
	{ "水分補給を忘れずに！", "remember to stay hydrated" },
	{ "停電して落ちました", "my power went out and I disconnected" },
	{ "ルーターを再起動してきます", "restarting my router, brb" },
}

for _, c in ipairs(JA_CASES) do
	local got = T.TranslateJaToEn(c[1])
	check(c[1], got, c[2])
end

print(string.format("wave13_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
