-- Wave 12 evaluation suite (Cycles 106-115):
--  106. Verb+Object+Preposition frames (combine/replace/warn/equip/remind)
--  107. Passive + to-infinitive ("be expected/allowed/required to") & adjective collocations
--  108. ESO races, lore, alliances & vampire/werewolf bites ("free" -> 無料の, "tip <amt>", "have <NP> ready", "right before" + non-past, past-only participle guard, anchors/stage drop)
--  109. Raid leader instructions & strategy calls ("tighten up", "execute burn", "stack back up", "sync", "cone attack", "get targeted", "kite it", "rebuff")
--  110. Fractions, multipliers, sequences & groupings ("one third", "two thirds", "three quarters", "first/second half", "top 10", "double/triple/single", "side by side", "N out of M people")
--  111. Discourse markers for exemplification, clarification & summary ("in short", "to sum up", "as a rule", "that being said", "having said that", "in any case", "as a matter of fact", "beginner friendly", "in demand", "a five minute break")
--  112. Emphatic & idiomatic negation ("in the slightest", "far from", "anything but", "nothing to do with", "not a chance", "not bad at all", "don't get me wrong", "no wonder", "there is no way")
--  113-114. Cross-domain stress test & Japanese naturalness audit (ToPlain godan past & i-adj fixes, "keeps" dual reading, "phase <N>", "discord required", "is there any chance")
--  115. Ja -> En outgoing chat (Wave 9)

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
	-- Cycle 106: Verb+Object+Preposition frames
	{ "You should combine Relequen with Pillar of Nirn for single target", "ニルンの柱と単体対象のためにレレクエンを組み合わせるべきです" },
	{ "Replace your monster set with a mythic for parse builds", "神話アイテムに火力測定ビルドのためにモンスターセットを交換してください" },
	{ "He warned the group about the accidental pull", "彼は誤プルについてグループに警告しました" },
	{ "They equipped the new tank with crafted gear", "彼らは新しいタンクにクラフト装備を装備させました" },

	-- Cycle 107: Passive + to-infinitive & adjective collocations
	{ "We are expected to stack on the boss during execute", "ボスに処刑フェーズの間固まることを期待されています" },
	{ "Everyone is required to join discord for progression runs", "みんなは攻略練習周回のためにDiscordに参加することを求められています" },
	{ "I am disappointed with the drop rate in this dungeon", "このダンジョンでドロップ率にがっかりしています" },
	{ "That achievement is tied to the hard mode clear", "その実績はハードモードクリアに紐づいています" },

	-- Cycle 108: ESO races, lore & vampire/werewolf bites
	{ "LF vampire bite, can tip 5k", "ヴァンパイアの噛みつきを探しています、5kのチップを払えます" },
	{ "Anyone giving a free werewolf bite at the shrine?", "誰かが祠で無料のウェアウルフの噛みつきをあげていますか？" },
	{ "I have a free vamp bite ready, whisper me", "無料のヴァンパイアの噛みつきの準備ができています、ささやいてください" },
	{ "Dunmer and Altmer have the highest spell damage", "ダンマーとアルトマーは一番高い呪文ダメージを持っています" },
	{ "Can I cure vampirism at a priest?", "司祭で吸血鬼病を治してもいいですか？" },
	{ "Do not forget to feed before the trial or your vampire stage will drop", "試練の前に食べさせるのを忘れないでください、さもないとあなたのヴァンパイアステージは下がります" },
	{ "My werewolf ultimate ran out right before the boss died", "ボスが死ぬ直前に、私のウェアウルフアルティメットは切れました" },
	{ "Molag Bal's anchors are dropping in Auridon", "モラグ・バルのアンカーがオーリドンに降ってきています" },
	{ "Thank you so much for the free bite!", "本当に無料の噛みつきありがとうございます！" },

	-- Cycle 109: Raid leader calls & strategy reviews
	{ "Watch your positioning and tighten up the stack on the boss", "あなたの位置取りを見てください、ボスで固まりを詰めてください" },
	{ "Save your ult for the execute burn at 25%", "25%で処刑フェーズのバーンのためにアルティメットを温存してください" },
	{ "Spread out for the mechanics, then stack back up immediately", "ギミックのために散ってください、それから、すぐに再び固まってください" },
	{ "Focus the priority target first before touching the boss", "先にボスに触る前に優先目標を集中攻撃してください" },
	{ "Make sure to call your synergies and sync horns with the off tank", "必ずシナジーを呼んでください、サブタンクと角笛を合わせてください" },
	{ "Dodge roll the cone attack or it will one-shot you", "扇状攻撃を回避してください、さもないとそれはあなたを一撃で倒します" },
	{ "If you get targeted by the beam, kite it along the edge of the room", "もし光線に狙われていたら、部屋の端に沿ってそれを引き回してください" },
	{ "Let's reset and pull again after everyone rebuffs", "みんながバフをかけ直した後で、リセットしましょう、また引いてください" },

	-- Cycle 110: Fractions, multipliers, sequences & groupings
	{ "About one third of the guild is online right now", "今すぐギルドの約3分の1はオンラインです" },
	{ "Two thirds of the boss health is already gone", "ボス体力の3分の2はもう奪われています" },
	{ "Three quarters of the players are running oakensorc", "プレイヤーの4分の3はオーケンソサを使っています" },
	{ "The first half of the fight is easy, the second half is brutal", "戦いの前半は簡単です、後半は残忍です" },
	{ "We made it into the top 10 on the leaderboard this week", "今週ランキングにトップ10に入りました" },
	{ "You get double XP and double drops during this event", "このイベントの間経験値2倍とドロップ2倍を手に入れます" },
	{ "The two bosses stand side by side in the last room", "ボス2人が最後の部屋に並んで立ちます" },
	{ "We cleared three dungeons in a row without a single death", "一つの死なしでダンジョン×3を連続でクリアしました" },
	{ "Only two out of twelve people died on that mechanic", "12人中2人だけがそのギミックで死にました" },

	-- Cycle 111: Discourse markers & clarification
	{ "In short, we need more damage before the execute phase", "要するに、低体力時のとどめフェーズの前にもっとダメージが必要です" },
	{ "To sum up, stack on crown and drop ults on the call", "まとめると、グループリーダーに集合してください、アルティメットを合図に合わせて撃ってください" },
	{ "In general, heavy attack builds are very beginner friendly", "一般に、重攻撃中心のビルドはとても初心者向けです" },
	{ "As a rule, never stand behind the tank during a cleave", "原則として、タンクの後ろに範囲巻き込み攻撃の間立たないでください" },
	{ "That being said, we still made great progress tonight", "そうは言っても、今夜まだすごい進歩を遂げました" },
	{ "Having said that, I think we can clear this next week", "そうは言っても、来週これをクリアできると思います" },
	{ "In any case, let's take a five minute break", "いずれにせよ、5分の休憩を取りましょう" },
	{ "As a matter of fact, I got the trifecta last night", "実を言うと、昨夜トリフェクタを手に入れました" },

	-- Cycle 112: Emphatic & idiomatic negation
	{ "I'm not worried in the slightest", "少しも心配していません" },
	{ "That boss fight is far from easy", "そのボス戦は決して簡単ではありません" },
	{ "He is anything but a beginner, he has every trifecta", "彼は決して初心者ではありません、彼はすべてのトリフェクタを持っています" },
	{ "That bug has nothing to do with your add-ons", "そのバグはあなたのアドオンと関係がないです" },
	{ "Not a chance we finish before midnight", "真夜中の前に終わらせるなんてありえません" },
	{ "This build is not bad at all for solo arenas", "このビルドはソロアリーナのために全く悪くないです" },
	{ "Don't get me wrong, the dungeon is fun", "誤解しないでください、ダンジョンは楽しいです" },
	{ "No wonder the tank died, nobody healed him", "タンクは死んだのも無理はありません、誰も彼を回復しませんでした" },
	{ "There is no way I'm farming that lead again", "またその手がかりを集めているなんてありえません" },

	-- Cycles 113-114: Cross-domain stress test & naturalness audit
	{ "Good attempt everyone, phase 1 was super clean", "いい試み、みんな、フェーズ1はとてもきれいでした" },
	{ "My game keeps stuttering", "私のゲームはカクつき続けます" },
	{ "In short, we need 1 tank and 2 dps for vDSR prog tonight at 9 pm EST, discord required, mic optional", "要するに、今夜午後9時(EST)にvDSR攻略練習のためにタンク1人とDPS2人が必要です、Discord必須、マイク任意" },
	{ "Is there any chance we can take a five minute break?", "5分の休憩を取れる可能性はありますか？" },
}

for _, c in ipairs(CASES) do
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
end

-- Cycle 115: Ja -> En outgoing chat (Wave 9)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "ヴァンパイアの噛みつきをお願いできますか？", "can I get a vampire bite please?" },
	{ "ウェアウルフの噛みつきを無料で譲れます", "I have a free werewolf bite" },
	{ "リフテンの祠で待っています", "waiting at riften shrine" },
	{ "フェーズ1はとても綺麗でした", "phase 1 was very clean" },
	{ "処刑フェーズのためにアルティメットを温存してください", "save your ult for execute" },
	{ "範囲攻撃を重ねないでください", "don't overlap aoe" },
	{ "雑魚を先に倒してください", "kill adds first" },
	{ "攻撃を止めてください", "stop dps" },
	{ "私の合図でウォーホーンを撃ってください", "drop war horn on my mark" },
	{ "5分間の休憩を取りましょう", "let's take a 5 minute break" },
	{ "ボスの攻撃を避けてください", "dodge the boss's attacks" },
	{ "誤解しないでください、とても楽しいです", "don't get me wrong, very fun" },
	{ "もう一度挑戦しましょう", "let's try again" },
	{ "無料の噛みつき本当にありがとうございます！", "thank you so much for the free bite" },
}

for _, c in ipairs(JA_CASES) do
	local got = T.TranslateJaToEn(c[1])
	check(c[1], got, c[2])
end

print(string.format("wave12_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
