-- Wave 37 evaluation suite (Cycles 356-365):
--  356. Crafting & quality abbreviations ("golded inferno staff", "nirnhoned trait", "mats included", "tips appreciated", "purple quality", "quick craft")
--  357. Potions, runes & materials ("tri-pots", "spell crit pots", "weapon crit pots", "immovability pots", "hakeijo runes", "potent/fortified nirncrux")
--  358. Causative & mail flow ("had his gear golded out", "let me get that crafted for you", "send the gear right back")
--  359. Trade idioms & safety ("keep the change", "asking for gold up front", "lock your gear")
--  365. Ja -> En outgoing chat (Wave 33)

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
	-- Cycle 356: Crafting & quality abbreviations
	{ "Can someone craft me a golded inferno staff with nirnhoned trait?", "誰か、ニルンホーン特性と私に金強化された業火の杖をクラフトしてもらえますか？" },
	{ "Can you upgrade this chest piece to purple? Mats included and tips appreciated!", "紫にこの胴体装備を強化してもらえますか？素材込み、チップ歓迎！" },
	{ "I can make you a full set in purple quality for free", "紫品質であなたにフルセットを無料で作れます" },
	{ "Keep the change, thanks for the quick craft!", "お釣りは取っておいてください、素早いクラフトありがとう！" },

	-- Cycle 357: Potions, runes & materials
	{ "WTB 5 potent nirncrux and 2 fortified nirncrux, COD me", "5個の強力なニルンクルクスと2個の強化ニルンクルクスを買いたいです、代金引換で送ってください" },
	{ "How much for a full stack of tri-pots or spell crit pots?", "3種回復ポーションか呪文クリティカルポーションの最大数までまとまったアイテムはいくらですか？" },
	{ "I need weapon crit pots and immovability pots for Cyrodiil tonight", "今夜シロディールのために武器クリティカルポーションと行動妨害耐性ポーションが必要です" },
	{ "Does anyone have extra heroism pots or hakeijo runes for sale?", "誰か販売のために追加の勇壮ポーションかハケイジョのルーンを持っていますか？" },

	-- Cycle 358: Causative & mail flow
	{ "I got my sword upgraded to gold by a guild crafter", "剣にギルドクラフターで金強化してもらいました" },
	{ "He had his gear golded out before the trial", "彼は試練の前に彼の装備を金強化してもらいました" },
	{ "Let me get that crafted for you right away", "すぐに私にあなたのためにそれをクラフトさせてください" },
	{ "Just mail me the mats and I will send the gear right back", "ちょうど私に素材をメールで送ります、すぐに装備を送り返します" },

	-- Cycle 359: Trade idioms & safety
	{ "That motif page is going for 200k on the guild traders right now", "今すぐそのモチーフページはギルドトレーダーで200kで取引されています" },
	{ "Watch out for scammers asking for gold up front", "ゴールドを前払いで求めている詐欺師に気をつけてください" },
	{ "Make sure you lock your gear so you do not decon it by mistake", "それを間違って分解しないように、装備をロックするようにしてください" },
}

for _, c in ipairs(CASES) do
	check(c[1], T.Translate(c[1]), c[2])
end

-- Cycle 365: Ja -> En outgoing chat (Wave 33)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "ニルンホーン特性の金強化業火の杖を作ってもらえますか", "can someone craft me a golded inferno staff with nirnhoned trait?" },
	{ "素材込み、チップ歓迎です", "mats included, tips appreciated!" },
	{ "クラフト料金なし、自分の素材だけ用意してください", "no crafting fee, just provide your own mats" },
	{ "3種回復ポーションか呪文クリティカルポーションはいくらですか", "how much for tri-pots or spell crit pots?" },
	{ "武器クリティカルポーションと行動妨害耐性ポーションが必要です", "I need weapon crit pots and immovability pots" },
	{ "ハケイジョのルーンの余りはありますか", "does anyone have extra hakeijo runes?" },
	{ "素材をメールしてくれればすぐに装備を送り返します", "mail me the mats and I'll send the gear right back" },
	{ "お釣りは取っておいてください、素早いクラフトありがとう", "keep the change, thanks for the quick craft!" },
	{ "前払いでゴールドを求める詐欺師に気をつけてください", "watch out for scammers asking for gold up front" },
	{ "間違って分解しないように装備をロックしてください", "lock your gear so you don't decon it by mistake" },
	{ "すぐにあなたのためにクラフトしますね", "let me get that crafted for you right away" },
}

for _, c in ipairs(JA_CASES) do
	check(c[1], T.TranslateJaToEn(c[1]), c[2])
end

print(string.format("wave37_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
