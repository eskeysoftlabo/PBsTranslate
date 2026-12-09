-- Wave 47 evaluation suite (Cycles 456-465):
--  456. Console Cyrodiil shorthand ("omw 2 chal fd rn", "need reps on ash inner", "chal clear", "moving 2 brin next")
--  457. AP ticks & siege status ("huge d tick", "nice o tick", "oil is up", "camp up at chal farm")
--  458. PvP tactical calls ("anyone close?", "stop chasing kills", "cant fight them w/o a healer tbh", "blues pushing glade bd w/ 3 rams")
--  465. Ja -> En outgoing chat (Wave 43)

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

local CYRO_CASES = {
	{ "omw 2 chal fd rn, need camp behind rock", "向かっている途中、今すぐチャルマン砦の正門に、岩の後ろで前線キャンプが必要です" },
	{ "camp up at chal farm, port now!", "チャルマン砦農場に前線キャンプが建っています、今ポートしてください！" },
	{ "need reps on ash inner, wall is at 20 percent", "アッシュ砦の内門で修理が必要です、壁は20パーセントにあります" },
	{ "huge d tick at roe, 15k ap!", "ローベック砦に巨大な防衛ティック、15k同盟ポイント！" },
	{ "nice o tick at fare, gg ad", "フェアユール砦にいい攻撃ティック、いい戦いでした、アルドメリ・ドミニオン" },
	{ "reds flipping nik lm, anyone close?", "パクト勢がニケリ基地製材所を奪っています、誰か近くにいますか？" },
	{ "blues pushing glade bd w/ 3 rams", "カバナント勢は破城槌×3でグレイドミスト砦の裏門を攻めています" },
	{ "cant fight them w/o a healer tbh", "ヒーラーなしで彼らと戦えません、正直に言うと" },
	{ "chal clear, moving 2 brin next", "チャルマン砦は安全です、ブリンドル砦に次に動いています" },
	{ "stop chasing kills and get on the flag!", "キルを追いかけないでください、旗に乗ってください！" },
	{ "hold the breach, oil is up!", "突破口を守ってください、燃え盛る油が設置されました！" },
	{ "any ball group running rn? x", "今すぐ周回しているボールグループはいますか？グループを探しています" },
}

T.SetCyrodiilPriority(true)
for _, c in ipairs(CYRO_CASES) do
	check(c[1], T.Translate(c[1]), c[2])
end
T.SetCyrodiilPriority(false)

-- Cycle 465: Ja -> En outgoing chat (Wave 43)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "今すぐチャルマン砦の正門に向かっています、キャンプ必要", "omw 2 chal fd rn, need camp" },
	{ "アッシュ砦の内門で修理が必要です、壁が20パーセントです", "need reps on ash inner, wall is at 20 percent" },
	{ "フェアユール砦でいい攻撃ティックでした、いい戦いでした", "nice o tick at fare, gg" },
	{ "パクト勢がニケリ基地製材所を奪っています、誰か近くにいますか", "reds flipping nik lm, anyone close?" },
	{ "チャルマン砦は安全です、次はブリンドル砦に向かいます", "chal clear, moving 2 brin next" },
	{ "キルを追いかけないで、旗に乗ってください！", "stop chasing kills and get on the flag!" },
	{ "突破口を守って、燃え盛る油が設置されました！", "hold the breach, oil is up!" },
	{ "今走っているボールグループありますか？グループ希望", "any ball group running rn? x" },
}

for _, c in ipairs(JA_CASES) do
	check(c[1], T.TranslateJaToEn(c[1]), c[2])
end

print(string.format("wave47_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
