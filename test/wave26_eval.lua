-- Wave 26 evaluation suite (Cycles 246-255):
--  246. Polite requests & permission ("would you mind sharing", "do you mind if I swap", "bring my friend" -> 連れてくる)
--  247. Stative & passive idioms ("getting used to", "tired of farming", "short on healers", "can anyone flex?" -> 別ロールを担当する, "teaching runs", "fed up with")
--  248. Solo & 4-man Arenas ("Flawless Conqueror", "Veteran Maelstrom Arena", "poison stage", "Vateshran Hollows", "Blackrose Prison", "Dragonstar Arena")
--  249. Inventory, Banking & Guild Hall Amenities ("inventory space", "clear out", "message of the day", "aetherial well", "pack merchant", "promote me" -> 昇格させる)
--  250. Temporal precision & scheduling ("9 pm sharp", "be on time", "in half an hour", "by the end of the week", "earlier today", "later tonight", "first thing tomorrow")
--  251-252. Combat recovery & encouragement ("wipe it up", "line of sight the archers", "break free", "close call", "first try")
--  255. Ja -> En outgoing chat (Wave 23)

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
	-- Cycle 246: Polite requests & permission
	{ "Would you mind sharing the daily quest with me?", "私とデイリークエストを共有してもらえますか？" },
	{ "Do you mind if I swap to my healer before the next boss?", "ヒーラーに次のボスの前に切り替えてもいいですか？" },
	{ "Is it okay if I bring my friend to the normal trial?", "もし私がノーマル試練に友達を連れてきたら、それは大丈夫ですか？" },

	-- Cycle 247: Stative & passive idioms
	{ "I am getting used to the new arcanist rotation", "新しいアルカニストスキル回しに慣れています" },
	{ "She is really tired of farming this same dungeon every day", "彼女は毎日この同じダンジョンを周回することに本当に飽きています" },
	{ "We are short on healers tonight, can anyone flex?", "今夜私たちはヒーラーが不足しています、誰か、別ロールを担当してもらえますか？" },
	{ "This guild is known for friendly teaching runs", "このギルドは親切な初心者講習レイドで知られています" },
	{ "I am totally fed up with this stuck combat bug", "この戦闘状態が解けないバグに完全にうんざりしています" },

	-- Cycle 248: Solo & 4-man Arenas
	{ "I finally got Flawless Conqueror in Veteran Maelstrom Arena!", "ついにベテランメイルストローム・アリーナで完璧な征服者を手に入れました！" },
	{ "The poison stage in vMA always kills me on the final round", "vMAの毒ステージはいつも最終ラウンドで私を倒します" },
	{ "Anyone want to farm Vateshran Hollows or Blackrose Prison for weapons?", "誰かが武器のためにヴァテシュラン洞窟かブラックローズ監獄を周回したいですか？" },
	{ "I still need the perfected inferno staff from Dragonstar Arena", "まだドラゴンスター・アリーナからパーフェクト業火の杖が必要です" },

	-- Cycle 249: Inventory, Banking & Guild Hall Amenities
	{ "My inventory space is full, let me clear out my storage coffers", "私のインベントリ容量はいっぱいです、私に私の保管箱を片付けさせてください" },
	{ "Check the message of the day for this week's guild events", "今週のギルドイベントのために本日のメッセージを確認してください" },
	{ "Our guild hall has every attunable crafting station and an aetherial well", "私たちのギルドホールはすべての調和可能なクラフト台とエーテルの泉を持っています" },
	{ "Visit the pack merchant to upgrade your bag space on new characters", "新しいキャラクターにバッグ容量を強化しにバッグ商人を訪れてください" },
	{ "Can an officer promote me so I can withdraw from the guild bank?", "オフィサーは私を昇格させられますか？そうすればギルド銀行から引き出せます？" },

	-- Cycle 250: Temporal precision & scheduling
	{ "Raid starts at 9 pm sharp, please be on time", "レイドは午後9時にきっかり始まります、時間通りに来てください" },
	{ "I will be back in half an hour after dinner", "夕ごはんの後で30分後に戻ります" },
	{ "Let us finish the weekly trial by the end of the week", "今週末までに毎週の試練を終わらせましょう" },
	{ "I farmed three leads earlier today and will do more later tonight", "今日の早い時間に手がかり×3を集めて、今夜遅くにもっとします" },
	{ "I will mail you the gold first thing tomorrow", "明日の朝一番にあなたにゴールドをメールで送ります" },

	-- Cycles 251-252: Combat recovery & encouragement
	{ "Wipe it up, let us reset the fight and pull clean", "一度全滅してやり直しましょう、戦いをリセットしましょう、きれいに引いてください" },
	{ "Line of sight the archers behind the pillar and stack tight", "柱の後ろで弓兵の射線を切ってください、密集してください" },
	{ "Make sure you break free right away if you get stunned", "もしスタンさせられていたら、すぐに打破するようにしてください" },
	{ "That was such a close call, we barely survived that mechanic!", "それはそんな間一髪でした、そのギミックをかろうじて生き残りました！" },
	{ "Nice job everyone, we got a clean clear on the first try!", "よくやった、みんな、最初の挑戦できれいなクリアを手に入れました！" },
}

for _, c in ipairs(CASES) do
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
end

-- Cycle 255: Ja -> En outgoing chat (Wave 23)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "デイリークエストを共有してもらえますか？", "would you mind sharing the daily quest?" },
	{ "ヒーラーに切り替えてもいいですか？", "do you mind if I swap to my healer?" },
	{ "新しいスキル回しに慣れてきました", "I'm getting used to the new rotation" },
	{ "今夜ヒーラーが不足しています", "we are short on healers tonight" },
	{ "戦闘バグにうんざりしています", "I'm fed up with this stuck combat bug" },
	{ "完璧な征服者をついに取りました", "I finally got Flawless Conqueror" },
	{ "インベントリがいっぱいです", "my inventory space is full" },
	{ "本日のメッセージを確認してください", "check the message of the day" },
	{ "午後9時きっかりに開始します", "raid starts at 9 pm sharp" },
	{ "明日の朝一番にゴールドを送ります", "I'll mail you the gold first thing tomorrow" },
	{ "一度全滅してやり直しましょう", "wipe it up, let's reset the fight" },
	{ "柱の後ろで弓兵の射線を切ってください", "line of sight the archers behind the pillar" },
	{ "今のは間一髪でした", "that was such a close call" },
	{ "最初の挑戦できれいにクリアしました", "we got a clean clear on the first try" },
}

for _, c in ipairs(JA_CASES) do
	local got = T.TranslateJaToEn(c[1])
	check(c[1], got, c[2])
end

print(string.format("wave26_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
