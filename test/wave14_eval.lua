-- Wave 14 evaluation suite (Cycles 126-135):
--  126. Phrasal verb expansion ("make up for", "burn out", "pass out", "freak out", "look after/の", "get along", "put up with", "come up with", "turn out", "turn down", "show up", "hang out", "end up")
--  127. Wh+infinitive, exclamatives & tag questions ("where to go for...", "let me know when to...", "whether to <V1> or <V2>", "what a <adj> <N> that was!", "maintenance day")
--  128. ESO Scribing, new trials & crafting mats ("meet me at <place> for <event>", "fresh run", "PC NA", "focus/signature scripts", "scripts" skill tag, "Lucent Citadel", "Scribing", "Luminous Ink")
--  129. Numbers, ranges, ratios & CP ("gear caps at CP 160", "until then", "anywhere from N to M", "CP 600+", "up to 12 players", "at least/most", "raid" verb)
--  130. Discourse fillers, hedges & corrections ("I mean,", "come to think of it", "if I recall correctly", "correct me if I'm wrong", "on second thought", "for real", "as far as I know")
--  131. Modal perfects & likelihood/certainty ("must/should/could/would/might have", "bound to", "likely to", "sure to", "ought to have", "last phase")
--  132-134. Guild events, raffles & cross-domain stress ("discord server", "backups", "no matter how long it takes", "minimum sales", "guild raffle", "charity auction")
--  135. Ja -> En outgoing chat (Wave 11)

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
	-- Cycle 126: Phrasal verbs
	{ "I cannot put up with this lag anymore", "このラグをもう我慢できません" },
	{ "We need to come up with a better strategy for phase 2", "フェーズ2のためにもっといい戦略を思いつく必要があります" },
	{ "I am really looking forward to the new chapter!", "本当に新しいチャプターを楽しみにしています！" },
	{ "I will make up for missing raid tonight", "今夜レイドを逃すことを埋め合わせます" },
	{ "We ran into a weird bug right before the final boss", "最終ボスの直前に変なバグに出くわしました" },
	{ "It turned out that the tank forgot to swap his gear", "タンクは彼の装備を切り替えるのを忘れたことが分かりました" },
	{ "She turned down the offer because the price was too low", "値段が低すぎましたから、彼女は提供を断りました" },
	{ "I am starting to burn out on farming transmute crystals", "変性クリスタルを周回することで燃え尽き始めています" },
	{ "I almost passed out from playing until 4 am", "ほとんど午前4時を遊ぶことから寝落ちしました" },
	{ "Do not freak out if you get targeted by the meteor", "もしメテオに狙われていたら、パニックにならないでください" },
	{ "Can you look after the adds while I rez the healer?", "私がヒーラーを蘇生する間に、雑魚の世話をしてもらえますか？" },
	{ "We ended up clearing on the very last pull of the night", "夜の本当に最後のプルでクリアすることになりました" },

	-- Cycle 127: Wh+infinitive, exclamatives & tags
	{ "I don't know what to craft next", "何を次にクラフトするべきか知りません" },
	{ "Can you tell me where to go for the undaunted quest?", "どこにアンドーンテッドクエストに行くべきか教えてもらえますか？" },
	{ "I have no idea how to beat the final boss on hard mode", "ハードモードで最終ボスの倒し方を分かりません" },
	{ "Let me know when to drop war horn", "いつウォーホーンを撃つべきか教えてください" },
	{ "I'm not sure whether to keep this ring or sell it", "この指輪を取っておくべきかそれを売るべきか分かりません" },
	{ "What a great pull that was!", "なんてすごいプルだったんでしょう！" },
	{ "That boss hits like a truck, doesn't it?", "そのボスはすさまじいダメージを与えます、ですよね？" },
	{ "It's maintenance day tomorrow, isn't it?", "明日それはメンテナンスの日です、ですよね？" },

	-- Cycle 128: ESO Scribing, new trials & crafting mats
	{ "Have you unlocked Scribing in West Weald yet?", "まだウェストウィールドで書記を解除しましたか？" },
	{ "Where do I farm Luminous Ink and grimoires?", "どこでルミナスインクとグリモアを周回しますか？" },
	{ "Meet me at the Skingrad wayshrine for Mirrormoor incursions", "ミラームーアの侵略のためにスキングラードウェイシュラインで会いましょう" },
	{ "LFM vLC fresh run, need 1 tank and 2 dps, link clear", "メンバー募集中、vLC新規周回、タンク×1とDPS×2が必要です、クリア実績をリンクしてください" },
	{ "WTB 50 columbine and 100 corn flower, COD ok", "50個のコロンバインと100個のヤグルマギクを買いたいです、代金引換は大丈夫です" },
	{ "How much does aetherial dust go for on PC NA right now?", "今すぐエーテルの塵はPC北米サーバーでいくら取引されますか？" },
	{ "I need 2 kuta and 4 mundane runes for my master writ", "上級依頼のためにクタ×2とありふれたルーン×4が必要です" },
	{ "Is zircon plating cheaper than chromium plating this week?", "今週ジルコンめっきはクロムめっきより安いですか？" },
	{ "Can someone link the Lucent Citadel loot table?", "誰か、ルーセント城塞ドロップ一覧をリンクしてもらえますか？" },
	{ "I finally got all my focus scripts and signature scripts!", "ついにすべてのフォーカススクリプトとシグネチャースクリプトを手に入れました！" },

	-- Cycle 129: Numbers, ranges, ratios & CP
	{ "Gear caps at CP 160, so wait until then to farm sets", "装備はCP 160で上限に達します、だから、セットを集めるためにそれまで待ってください" },
	{ "Looking for CP 600+ dps for vet trial progression", "ベテラン試練攻略練習のためにCP 600+DPSを探しています" },
	{ "It usually costs between 100k and 150k on guild traders", "それは普段100kと150kの間でギルドトレーダーでかかります" },
	{ "You can get anywhere from 5 to 10 transmute crystals per run", "周回ごとに5〜10の変性クリスタルを手に入れられます" },
	{ "Up to 12 players can join a trial group", "プレイヤー12人まで試練グループに参加できます" },
	{ "You need at least 80k dps for veteran hard mode trials", "ベテランハードモード試練のために少なくとも80kDPSが必要です" },
	{ "We raid from 8 pm to 10 pm EST every Friday", "毎週金曜日午後8時から午後10時(EST)にレイドします" },

	-- Cycle 130: Discourse fillers & hedges
	{ "I mean, the fight isn't hard once you know the mechanics", "つまり、あなたがギミックを知っているとき、戦いは難しくないです" },
	{ "Actually, I think we should swap to two healers for this boss", "実は、このボスのためにヒーラー2人に切り替えるべきだと思います" },
	{ "Never mind, I just found the lead in my bank!", "気にしないで、さっき銀行で手がかりを見つけました！" },
	{ "Come to think of it, I never turned in my daily writs today", "そういえば、今日毎日の依頼を報告しませんでした" },
	{ "As far as I know, that set still drops in Cloudrest", "私の知る限り、そのセットはまだクラウドレストにドロップします" },
	{ "If I recall correctly, the portal spawns at 70% and 40%", "私の記憶が正しければ、ポータルは70%と40%で湧きます" },
	{ "Correct me if I'm wrong, but you can't taunt that add", "間違っていたら訂正してください、あなたはその雑魚を挑発できません" },
	{ "For real, that was the cleanest clear we've ever had!", "マジで、それは今までで一番きれいなクリアでした！" },
	{ "On second thought, let's just run normal instead of vet", "考え直してみると、ちょうどベテランの代わりにノーマルを周回しましょう" },

	-- Cycle 131: Modal perfects & certainty/likelihood
	{ "You must have missed the mechanic when you blinked", "まばたきしたとき、ギミックを逃したに違いありません" },
	{ "We could have cleared if nobody had died on the last phase", "もし誰も最終フェーズで死ななかったら、クリアできたかもしれません" },
	{ "I would have joined the trial if I had gotten home earlier", "もし早く家に着いたら、試練に参加したでしょう" },
	{ "He might have forgotten to repair his armor", "彼は彼の防具を修理することを忘れたかもしれません" },
	{ "You are bound to get the lead eventually if you keep farming", "もし周回し続けたら、きっと結局手がかりを手に入れるはずです" },
	{ "Prices are likely to drop during the anniversary event", "値段はアニバーサリーイベントの間落とす可能性が高いです" },
	{ "That skill is meant to be used on cooldown", "そのスキルはクールタイムで使われることになっています" },
	{ "He is sure to pass the dps check with that setup", "彼はその構成で間違いなく火力チェックを通ります" },
	{ "I ought to have checked my food buff before we pulled", "私たちが引いた前に、料理バフを確認するべきでした" },

	-- Cycles 132-134: Guild events & stress checks
	{ "Our weekly raffle closes tonight at 10 pm EST, tickets are 5k each!", "今夜私たちの毎週の抽選会は午後10時(EST)に閉まります、チケットは各5kです！" },
	{ "Please message an officer or the guild master if you need bank access", "もしあなたに銀行アクセスが必要だったら、オフィサーかギルドマスターにメッセージを送ってください" },
	{ "Sign up on our discord server if you want a spot on the roster", "もしメンバー表で枠が欲しかったら、私たちのDiscordサーバーで登録してください" },
	{ "We need two backups for our core group progression run this Saturday", "この土曜日固定グループ攻略練習ランのために控えメンバー2人が必要です" },
	{ "No matter how long it takes, you are bound to get that drop eventually!", "どれほど長くかかっても、きっと結局そのドロップを手に入れるはずです！" },
	{ "What a clean clear that was! I am really looking forward to the next raid night", "なんてきれいなクリアだったんでしょう！本当に次のレイドの日を楽しみにしています" },
}

for _, c in ipairs(CASES) do
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
end

-- Cycle 135: Ja -> En outgoing chat (Wave 11)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "書記はもう解放しましたか？", "have you unlocked scribing yet?" },
	{ "ルミナスインクはどこで集められますか？", "where can I farm luminous ink?" },
	{ "今週のギルド抽選会に参加しました！", "I entered this week's guild raffle" },
	{ "今週の会費をギルド銀行に預けました", "I deposited my weekly dues in the guild bank" },
	{ "Discordサーバーで参加登録してください", "please sign up on our discord server" },
	{ "控えメンバーを2人募集しています", "looking for two backups" },
	{ "今夜は初心者歓迎の練習ランです！", "tonight is an open learning run, beginners welcome" },
	{ "装備の上限はCP160です", "gear caps at CP 160" },
	{ "いつウォーホーンを撃てばいいか教えてください", "let me know when to drop war horn" },
	{ "残すべきか売るべきか迷っています", "I'm not sure whether to keep it or sell it" },
	{ "間違っていたら訂正してください", "correct me if I'm wrong" },
}

for _, c in ipairs(JA_CASES) do
	local got = T.TranslateJaToEn(c[1])
	check(c[1], got, c[2])
end

print(string.format("wave14_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
