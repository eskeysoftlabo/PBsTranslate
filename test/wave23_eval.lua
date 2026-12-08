-- Wave 23 evaluation suite (Cycles 216-225):
--  216. Degree, result & sufficiency ("so bad that ...", "such a clean pull that ...", "nowhere near enough")
--  217. Double comparatives & progressive change ("the more ..., the higher ...", "getting worse and worse", "getting faster and faster each week")
--  218. ESO Crafting, Alchemy, Enchanting & Surveys ("tri-stat glyphs", "keen eye", "hirelings", "dragon's blood", "crimson nirnroot")
--  219. Zone, World Events & Overland ("abyssal geysers", "public dungeon group event", "mirrormoor mosaic")
--  220. Concession, exception & condition ("except for", "other than", "went great", "regardless of", "come first", "despite", "assuming", "provided that we keep buffs up")
--  221-222. Guild Recruitment & Roster Scheduling ("core team", "fill spot", "running late", "Discord roster", "no shows", "minimum parse requirement")
--  225. Ja -> En outgoing chat (Wave 20)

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
	-- Cycle 216: Degree, result & sufficiency
	{ "The lag was so bad that nobody could bar swap", "ラグがとても悪かったので、誰もバースワップできません" },
	{ "That was such a clean pull that we skipped the second phase", "それがとてもきれいなプルだったので、2番目の段階を飛ばしました" },
	{ "That damage is nowhere near enough for the trifecta", "そのダメージはトリフェクタのために全く足りないです" },

	-- Cycle 217: Double comparatives & progressive change
	{ "The more you practice your rotation, the higher your parse gets", "スキル回しを練習するほど、あなたのダミー相手の火力測定は高くなります" },
	{ "This lag is getting worse and worse every patch", "このラグはパッチごとにますます悪くなっています" },
	{ "Our clears are getting faster and faster each week", "毎週私たちのクリアはどんどん速くなっています" },

	-- Cycle 218: ESO Crafting, Alchemy, Enchanting & Surveys
	{ "Put skill points into keen eye and hirelings on your crafter", "鋭い目と助っ人の中にクラフターにスキルポイントを置いてください" },
	{ "Dragon's blood and crimson nirnroot are super expensive right now", "今すぐドラゴンの血とクリムゾン・ニルンルートはとても高いです" },

	-- Cycle 219: Zone, World Events & Overland
	{ "Let us clear the abyssal geysers in Summerset for the daily", "サマーセットでデイリーのためにアビサル・ゲイザーをクリアしましょう" },
	{ "Can someone help me with the public dungeon group event?", "誰か、パブリックダンジョングループイベントを手伝ってもらえますか？" },
	{ "There is a mirrormoor mosaic active near the north wayshrine", "北ウェイシュラインの近くに活発なミラームーアのモザイクがあります" },

	-- Cycle 220: Concession, exception & condition
	{ "Everyone survived the bomb except for one DPS", "みんなはDPS×1を除いて爆撃を生き残りました" },
	{ "Other than the lag spikes, tonight's raid went great", "ラグスパイク以外は、今夜のレイドがすごくうまくいきました" },
	{ "Regardless of your CP, mechanics always come first", "あなたのCPに関係なく、ギミックはいつも最優先になります" },
	{ "Despite wiping three times, we still got the clear", "3回全滅するにもかかわらず、まだクリアを手に入れました" },
	{ "Assuming everyone shows up on time, we pull at 9 pm", "みんなが時間通りに来ると仮定すると、午後9時に引きます" },
	{ "Provided that we keep buffs up, this boss melts fast", "私たちがバフを維持するという条件で、このボスは速く溶けます" },

	-- Cycles 221-222: Guild Recruitment & Roster Scheduling
	{ "Our core team needs a fill spot for vDSR prog tonight", "今夜私たちのコアチームはvDSR攻略練習のために補充枠が必要です" },
	{ "Sorry I am running late, I will show up in ten minutes", "ごめんなさい、遅れています、10分後に来ます" },
	{ "Please sign up on the Discord roster before Friday", "Discordで金曜日の前にメンバー表を登録してください" },
	{ "We had to reschedule raid night because of two no shows", "無断欠席×2のせいでレイドの日を日程変更しなければなりませんでした" },
	{ "Minimum parse requirement for the progression group is 90k", "攻略練習グループ用の最低DPS要件は90kです" },
}

for _, c in ipairs(CASES) do
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
end

-- Cycle 225: Ja -> En outgoing chat (Wave 20)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "練習すればするほどDPSが上がります", "the more you practice, the higher your DPS gets" },
	{ "ラグがどんどんひどくなっています", "the lag is getting worse and worse" },
	{ "クリアが毎週速くなっています", "our clears are getting faster each week" },
	{ "クロムめっきと完璧な魚卵を売ります", "WTS chromium plating and perfect roe" },
	{ "調査報告書と宝の地図を集めています", "I'm collecting survey reports and treasure maps" },
	{ "サマーセットのゲイザーを周回しませんか？", "anyone want to farm Summerset geysers?" },
	{ "パブリックダンジョンのグループイベントを手伝ってもらえますか？", "can someone help with the public dungeon group event?" },
	{ "ギミックが常に最優先です", "mechanics always come first" },
	{ "今夜のレイドはすごくうまくいきました", "tonight's raid went great" },
	{ "コアチームの補充枠を探しています", "our core team needs a fill spot" },
	{ "少し遅れています、10分で着きます", "running a bit late, I'll be there in 10 mins" },
	{ "Discordのメンバー表に登録してください", "please sign up on the Discord roster" },
	{ "レイドの日程を変更する必要があります", "we need to reschedule raid night" },
	{ "最低DPS要件は90kです", "minimum parse requirement is 90k" },
}

for _, c in ipairs(JA_CASES) do
	local got = T.TranslateJaToEn(c[1])
	check(c[1], got, c[2])
end

print(string.format("wave23_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
