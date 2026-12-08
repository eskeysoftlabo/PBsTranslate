-- Wave 20 evaluation suite (Cycles 186-195 — 200-Cycle Milestone Wave):
--  186. Reflexive & reciprocal ("help yourself to <NP>", "enjoy yourself", "brace yourself", "make yourself at home", "help each other out", "one another", "push yourself too hard", "slam" boss)
--  187. Existential & impersonal ("there seems/happens to be", "it appears that", "it is worth noting that", "double" verb, "back online", "open spot")
--  188. ESO Companions, Infinite Archive & Tales of Tribute ("Tho'at Replicanum", "cycle 3", "mystery verse", "archival fortunes", "tank companion", "anyone up for <NP>", "combo" verb)
--  189. ESO Dungeons & Trials ("Shipwright's Regret", "Graven Deep", "Coral Aerie", "Earthen Root Enclave", "Bal Sunnar", "Fang Lair", "Scalecaller Peak", "Moon Hunter Keep", "March of Sacrifices", "trifecta title", "secret bosses", "challenger achievement")
--  190. Correlative conjunctions & contrast ("either ... or ...", "need to be golded" passive inf, "just because ... does not mean ...", "the only reason ... is that ...")
--  191. PvP & IC tactical shorthand ("get oils and meatbags up", "bridge fight", "rez camp", "sieging", "lumbermill and farm", "do not feed them")
--  192. Conversational idioms & phrasal verbs ("after a few more pulls", "ring a bell", "on the same page", "out of the loop", "what changed", "wrap things up", "on your radar")
--  193-194. 200-Cycle Mega Audit ("I am back now", "full set", "training gear", "missing one healer", "duplicates", "outperform", "caught me off guard", "what broke")
--  195. Ja -> En outgoing chat (Wave 17)

dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/engine.lua")
local T = LoadEngine()

local passed, failed = 0, 0
local function check(input, got, want)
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
	-- Cycle 186: Reflexive & reciprocal
	{ "Help yourself to the food in the guild bank", "ギルド銀行の料理を自由にどうぞ" },
	{ "Enjoy yourself during the event!", "イベントの間楽しんでください！" },
	{ "Brace yourself, the boss is about to slam", "身構えてください、ボスは叩きつけるところです" },
	{ "Make yourself at home in my guild hall", "私のギルドホールでくつろいでください" },
	{ "We need to help each other out on this phase", "この段階でお互いを手伝う必要があります" },
	{ "Stop blaming one another and focus on the fight", "お互いを責めないでください、戦いに集中してください" },
	{ "Do not push yourself too hard, take a break", "無理をしすぎないでください、休憩してください" },

	-- Cycle 187: Existential & impersonal
	{ "There seems to be a bug with the dungeon finder", "ダンジョンファインダーとバグがあるようです" },
	{ "There happens to be an open spot in our raid", "たまたま私たちのレイドに空き枠があります" },
	{ "It appears that the servers are back online", "サーバーはオンラインに戻っているようです" },
	{ "It is worth noting that the drop rate doubled", "ドロップ率は2倍になったことは注目に値します" },

	-- Cycle 188: ESO Companions, Infinite Archive & Tales of Tribute
	{ "We reached Arc 4 before Tho'at Replicanum wiped us", "ソアト・レプリカナムが私たちを全滅する前に、アーク4に届きました" },
	{ "Watch out, a marauder spawned on cycle 3", "気をつけて、略奪者がサイクル3で湧きました" },
	{ "Always pick the mystery verse for extra archival fortunes", "いつも余分アーカイブの富のために謎の詩を選んでください" },
	{ "Isobel makes a great tank companion for solo arenas", "イソベルはソロアリーナのためにすごいタンクコンパニオンになります" },
	{ "Anyone up for a quick match of Tales of Tribute?", "誰か賛辞の物語のクイックマッチに行きませんか？" },
	{ "Focus on prestige and combo your patron cards", "名声に集中してください、パトロンカードをコンボしてください" },

	-- Cycle 189: ESO Dungeons & Trials
	{ "LFG vCA HM, going for the trifecta title", "グループ募集中、vCA、ハードモード、トリフェクタ称号を狙っています" },
	{ "Anyone need gear from Shipwright's Regret or Graven Deep?", "誰かが船大工の後悔かグレイヴン・ディープから装備が必要ですか？" },
	{ "We should kill all three secret bosses in Coral Aerie", "コーラル・エアリーですべての隠しボス3人を倒すべきです" },
	{ "Earthen Root Enclave and Bal Sunnar are today's pledges", "アーセンルート居留地とバル・サナーは今日の誓約です" },
	{ "Fang Lair HM and Scalecaller Peak HM are rough for pugs", "牙の巣ハードモードとスケイルコーラー・ピークハードモードは野良のために荒いです" },
	{ "Moon Hunter Keep and March of Sacrifices have great skins", "月狩人の砦と生贄の行進はすごいスキンを持っています" },
	{ "Congrats on the challenger achievement!", "チャレンジャー実績おめでとう！" },

	-- Cycle 190: Correlative conjunctions & contrast
	{ "We can either farm gear or run pledges tonight", "装備を集めるか、今夜誓約を周回できます" },
	{ "Both the front bar and the back bar need to be golded", "両方の表バーと裏バーが金強化されている必要があります" },
	{ "Just because you died does not mean it is a wipe", "死んだからといって、それは全滅だとは限りません" },
	{ "The only reason we wiped is that nobody interrupted", "全滅した唯一の理由は誰も妨害しなかったことです" },

	-- Cycle 191: PvP & IC tactical shorthand
	{ "Inc AD zerg at Chalman fd, get oils and meatbags up", "来るぞ、チャルマン砦の正門にドミニオンの大集団、燃え盛る油と肉袋を設置してください" },
	{ "Bridge fight is huge right now, drop a rez camp", "今すぐ橋の戦いは巨大です、蘇生キャンプを設置してください" },
	{ "They are sieging the milegate with coldfire trebs", "彼らはコールドファイアトレビュシェットでマイルゲートを攻城しています" },
	{ "Flip the lumbermill and farm to cut off their transitus", "彼らのトランシタスの祠を遮断するために製材所と農場を奪ってください" },
	{ "Ball group is farming the outpost, do not feed them", "ボールグループは前哨基地を周回しています、彼らにキルを稼がせないでください" },

	-- Cycle 192: Conversational idioms & phrasal verbs
	{ "We will figure it out after a few more pulls", "あといくつかのプルの後でそれを理解します" },
	{ "Does that boss name ring a bell?", "そのボス名前に聞き覚えはありますか？" },
	{ "Let us make sure everyone is on the same page before pulling", "引く前にみんなが認識が一致しているようにしましょう" },
	{ "Sorry I am out of the loop, what changed in this patch?", "ごめんなさい、事情を知らないです、何が今回のパッチで変わりましたか？" },
	{ "Let us wrap things up after this last boss", "この最終ボスの後で切り上げましょう" },
	{ "Keep that dungeon on your radar for double drops", "ドロップ2倍のためにそのダンジョンを注目リストに取っておいてください" },

	-- Cycles 193-194: 200-Cycle Mega Audit
	{ "Sorry my ping spiked to 999, I am back now.", "ごめんなさい、私のPingは999に急上昇しました、今戻っています。" },
	{ "How much gold do you charge for a full set of training gear?", "訓練装備のフルセットのためにどれくらいのゴールドを請求しますか？" },
	{ "We are missing one healer for vSS HM, whisper me your role if interested.", "vSSハードモードのためにヒーラー1人が不足しています、私にあなたのロールをささやいてください、興味があれば。" },
	{ "Anyone want to trade motifs? I have tons of duplicates in my bank.", "誰かがスタイルを交換したいですか？銀行でたくさんの重複を持っています。" },
	{ "Does stamina arcanist still outperform magicka templar in trials?", "スタミナアルカニストはまだ試練でマジカテンプラーを上回りますか？" },
	{ "That boss mechanic caught me off guard, my bad guys.", "そのボスギミックは私の不意を突きました、私のミスです、みんな。" },
	{ "What broke in this update?", "何がこのアップデートで壊れましたか？" },
}

for _, c in ipairs(CASES) do
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
end

-- Cycle 195: Ja -> En outgoing chat (Wave 17)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "自由にどうぞ", "help yourself" },
	{ "無理をしすぎないでください", "don't push yourself too hard" },
	{ "イベントを楽しんでください", "enjoy yourself during the event" },
	{ "無限のアーカイブに行きませんか？", "anyone up for Infinite Archive?" },
	{ "賛辞の物語のクイックマッチに行きませんか？", "anyone up for a quick match of Tales of Tribute?" },
	{ "隠しボスを全部倒しましょう", "let's kill all secret bosses" },
	{ "トリフェクタ称号を狙っています", "going for the trifecta title" },
	{ "死んだからといって全滅とは限りません", "just because you died doesn't mean it's a wipe" },
	{ "表バーも裏バーも金強化する必要があります", "both front bar and back bar need to be golded" },
	{ "油と肉袋を設置してください", "get oils and meatbags up" },
	{ "蘇生キャンプを置いてください", "drop a rez camp" },
	{ "みんなの認識を合わせましょう", "let's make sure everyone is on the same page" },
	{ "今回はここまでにしましょう", "let's call it a day" },
	{ "このボスで切り上げましょう", "let's wrap things up after this boss" },
}

for _, c in ipairs(JA_CASES) do
	local got = T.TranslateJaToEn(c[1])
	check(c[1], got, c[2])
end

print(string.format("wave20_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
