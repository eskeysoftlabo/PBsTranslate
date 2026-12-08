-- Wave 15 evaluation suite (Cycles 136-145):
--  136. Time, frequency & duration idioms ("every few minutes", "last update", "all day long", "for ages", "day by day", "make it back", "speed run achievement", "glitch" verb)
--  137. Location, direction & movement ("right next to", "waterfall", "lever", "on my way to", "clockwise", "beam phase")
--  138. Crafting, traits & transmute ("run bloodthirsty/infused", "sharpened", "body/small/large pieces", "level <N>", "Order's Wrath", "deconstruct", "reconstruct")
--  139. Loot sharing, role swap & recruitment ("flex <role>", "got room for", "up for grabs", "something came up", "drop group")
--  140-141. Cause/purpose & cleft/emphasis ("lag spike", "due to", "thanks to", "so that", "in order to", "all I need is", "what matters is", "if anything", "ToPlain" godan dictionary-form fixes)
--  142-144. PvP/BG/Imperial City advanced calls & dict audit ("capture points", "defensive/offensive tick", "hold inner keep -> 死守する", "cut off" class fix -> 遮断してください, "rotate")
--  145. Ja -> En outgoing chat (Wave 12)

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
	-- Cycle 136: Time, frequency & duration
	{ "My game freezes every few minutes since the last update", "私のゲームは前回のアップデートから数分ごとにフリーズします" },
	{ "He has been farming that lead all day long", "彼はその手がかりを一日中集めています" },
	{ "We waited in queue for ages before it finally popped", "それがついに発動する前に、キューですごく長い間待ちました" },
	{ "I check guild traders from time to time for cheap motifs", "安いスタイルのためにギルドトレーダーをときどき確認します" },
	{ "Sooner or later we are going to clear vDSR hard mode", "遅かれ早かれ、vDSRハードモードをクリアするつもりです" },
	{ "Our group is getting cleaner day by day", "私たちのグループは日に日にきれいになっています" },
	{ "In the meantime, let's clear the trash mobs up to the boss", "その間に、ボスまで雑魚敵をクリアしましょう" },
	{ "Please arrive on time so we can pull right at 9", "私たちがちょうど9時に引けるように、時間通りに着いてください" },
	{ "We made it back just in time for the boss fight!", "ボス戦のためにぎりぎり間に合って戻りました！" },
	{ "We are running out of time for the speed run achievement!", "スピードラン実績のために時間がなくなっています！" },
	{ "Every now and then the boss glitches through the wall", "時々、ボスは壁を通ってバグります" },

	-- Cycle 137: Location, direction & movement
	{ "The transmute station is right next to the crafting tables", "変性台はクラフト台のすぐ隣にあります" },
	{ "There is a chest on top of the hill behind the ruins", "丘の上に遺跡の後ろに宝箱があります" },
	{ "The skyshard is at the bottom of the cave near the waterfall", "スカイシャードは洞窟の下に滝の近くにあります" },
	{ "Go upstairs and pull the lever to open the gate", "上の階へ行ってください、門を開けるためにレバーを引いてください" },
	{ "I am on my way to Mournhold right now", "今すぐモーンホールドに向かっています" },
	{ "Stay within range of the healer so you get buffs", "バフを手に入れるように、ヒーラーの範囲以内にいてください" },
	{ "Move clockwise around the room during the beam phase", "ビームフェーズの間部屋を時計回りにあちこち動いてください" },

	-- Cycle 138: Crafting, traits & transmute
	{ "Can someone craft me a CP 160 Order's Wrath set in divines?", "誰か、神々で私にCP 160秩序の怒りセットをクラフトしてもらえますか？" },
	{ "Should I run bloodthirsty or infused on my jewelry?", "宝飾品に血の渇望か注入を使うべきですか？" },
	{ "Do you need a precise or sharpened inferno staff?", "正確なか鋭利業火の杖が必要ですか？" },
	{ "Can anyone craft a nirnhoned sword for research? I have the nirncrux", "誰か、研究のためにニルンホーン剣をクラフトしてもらえますか？ニルンクルクスを持っています" },
	{ "I need to deconstruct all this intricate gear to level blacksmithing", "鍛冶をレベル上げするためにこのすべての複雑特性の装備を分解する必要があります" },
	{ "It only costs 25 transmute crystals to reconstruct if you have the whole sticker book", "もしあなたが全体のステッカーブックを持っていたら、それは再構築するために変性クリスタル×25だけかかります" },
	{ "Can someone make me level 10 training gear for my new alt?", "誰か、私に私の新しいサブキャラ用のレベル10訓練装備を作ってもらえますか？" },
	{ "Gold out your weapons first, purple is fine for body pieces", "先に武器を金強化してください、紫は防具部位のために大丈夫です" },

	-- Cycle 139: Loot sharing, role swap & recruitment
	{ "Looking for Pillar of Nirn dagger if anyone gets it!", "もし誰かがそれを手に入れたら、ニルンの柱ダガーを探しています！" },
	{ "Does anyone want to swap roles? I can flex tank or healer", "誰か、ロールを切り替えたいですか？タンクかヒーラーを担当できます" },
	{ "Got room for one more dps in your group?", "あなたのグループにあとDPS×1の空きはありますか？" },
	{ "Sorry everyone, something came up, I have to drop group after this boss", "ごめんなさい、みんな、急用ができました、このボスの後でグループを抜けなければなりません" },
	{ "I already have everything collected, so all my drops are up for grabs", "もう全部を集めてもらいます、だから、私のすべてのドロップは早い者勝ちです" },

	-- Cycles 140-141: Cause/purpose & cleft/emphasis
	{ "We wiped because of the lag spike during execute", "ラグスパイクのせいで処刑フェーズの間全滅しました" },
	{ "Due to server maintenance, tonight's trial is postponed", "サーバーメンテナンスのせいで、今夜の試練が延期されています" },
	{ "Thanks to our healers, nobody died on that pull!", "私たちのヒーラーのおかげで、誰もそのプルで死にませんでした！" },
	{ "We stacked behind the boss so that the cleave wouldn't hit us", "範囲巻き込み攻撃が私たちを叩かないように、ボスの後ろで固まりました" },
	{ "I farmed vMA for weeks in order to get the inferno staff", "業火の杖を手に入れるために、何週間もvMAを周回しました" },
	{ "That's why you always bring extra soul gems to vet trials", "だからいつもベテラン試練に追加の魂石を持ってきます" },
	{ "All I need is the inferno staff to finish my sticker book", "必要なのは私のステッカーブックを終わらせるために業火の杖だけです" },
	{ "What matters is that everyone has fun and learns the mechanics", "大切なのはみんなは楽しみを持っていて、ギミックを学ぶことです" },
	{ "If anything, this boss is easier with ranged dps", "むしろ、このボスは遠隔DPSともっと簡単です" },
	{ "It was the tank who saved that pull with a clutch barrier!", "それは神がかった障壁でそのプルを救ったタンクでした！" },
	{ "Not only did we clear hard mode, we also got no death!", "私たちがハードモードをクリアするだけでなく、私たちもノーデスを手に入れました！" },

	-- Cycles 142-144: PvP/BG/Imperial City & dict audit
	{ "It is a flag game, stay on the capture points and stop chasing kills!", "それは旗ゲームです、占領ポイントにいてください、キルを追いかけないでください！" },
	{ "Defend our relic! Two enemies are sneaking behind our base", "私たちのレリックを守ってください！敵×2は私たちの基地の後ろで隠密しています" },
	{ "Anyone want to farm Tel Var in the Imperial City sewers?", "誰かがインペリアルシティ下水道でテルヴァーを周回したいですか？" },
	{ "EP picked up Volendrung near Sejanus, everyone defend Chalman!", "エボンハート・パクトはセヤヌス基地の近くでヴォレンドラングを拾いました、みんな、チャルマン砦を守ってください！" },
	{ "We need to dethrone the current emperor before they flip the whole map", "彼らが全体のマップを奪う前に、現在の皇帝を廃帝にする必要があります" },
	{ "Hold the inner keep for the defensive tick, do not leave yet!", "防衛側APティックのために砦の内門を死守してください、まだ出ないでください！" },
	{ "Nice offensive tick, 40k AP just from taking Aleswell!", "いい攻撃側APティック、アレスウェル砦を取ることから40kアライアンスポイントちょうど！" },
	{ "Scroll runner heading north toward Bleakers, cut them off!", "侵入者の基地の方へ北に向かっているエルダースクロールランナー、彼らを遮断してください！" },
	{ "Crazy King is so chaotic, just rotate to the next flag together", "クレイジーキングはとても混沌としています、ちょっと次の旗に一緒にローテ移動してください" },
}

for _, c in ipairs(CASES) do
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
end

-- Cycle 145: Ja -> En outgoing chat (Wave 12)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "秩序の怒りセットをクラフトしてもらえますか？", "can someone craft me Order's Wrath?" },
	{ "研究用にニルンホーンの剣を作ってもらえますか？", "can someone craft a nirnhoned sword for research?" },
	{ "ステッカーブック用に譲ってもらえますか？", "could I have that for my sticker book?" },
	{ "タンクかヒーラーを担当できます", "I can flex tank or healer" },
	{ "あと1人分の空きはありますか？", "got room for one more?" },
	{ "急用ができたのでこのボスの後で抜けます、すみません", "something came up, I have to drop group after this boss, sorry" },
	{ "ドロップ品は全部早い者勝ちです！", "all my drops are up for grabs" },
	{ "テルヴァーを銀行に預けてから中央に行きましょう", "let's bank our Tel Var before heading to the center" },
	{ "防衛APティックまで内門を守りましょう！", "let's hold the inner keep for the defensive tick" },
	{ "次の旗へ一緒に移動しましょう", "let's rotate to the next flag together" },
	{ "ラグスパイクのせいで全滅しました", "we wiped because of a lag spike" },
}

for _, c in ipairs(JA_CASES) do
	local got = T.TranslateJaToEn(c[1])
	check(c[1], got, c[2])
end

print(string.format("wave15_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
