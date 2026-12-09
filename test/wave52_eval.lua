-- Wave 52 evaluation suite (Blind-test #2 hardening & v1.8.1 release):
--  1. "running <num/numword> <unit> late" & "running a bit/little late"
--  2. "<be> way <adj>" intensifier ("is way overpriced")
--  3. "work tomorrow morning / work early tomorrow / work in the morning"
--  4. Gerund/participle "hitting CP <num>" -> "到達する/に", "hitting <num>k" -> "出す/を"
--  5. Combat "finishes/cast [its/the] channel" -> noun "詠唱"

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
	{ "Sorry I am running ten minutes late, traffic was terrible today", "ごめんなさい、10分遅れています、今日交通はひどかったです" },
	{ "I am running 5 mins late, start without me", "5分遅れています、私なしで始めてください" },
	{ "I am running a bit late", "少し遅れています" },
	{ "That furnishing blueprint is way overpriced, wait until the event ends", "その家具設計図(木工)ははるかに割高です、イベントが終わるまで、待ってください" },
	{ "I am gonna call it a night, work tomorrow morning, catch you guys later!", "今日は切り上げるつもりです、明日の朝仕事があります、みんなまた後で！" },
	{ "Congrats on hitting CP 160! Now you can finally farm endgame gear", "CP 160に到達することおめでとう！今ついにエンドコンテンツ装備を集められます" },
	{ "Congrats on hitting 100k on the trial dummy!", "試練用の火力測定ダミーで100kを出すことおめでとう！" },
	{ "Do not forget to bash the caster add before it finishes its channel", "それがその詠唱を終わらせる前に、キャスター雑魚を妨害するのを忘れないでください" },
}

for _, c in ipairs(CASES) do
	check(c[1], T.Translate(c[1]), c[2])
end

-- Ja -> En outgoing chat (Wave 48)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "ごめん10分遅れています、今日渋滞がひどくて", "sorry I'm running ten minutes late, traffic was terrible" },
	{ "5分遅れます、先にはじめていてください", "I'm running 5 mins late, start without me" },
	{ "その家具の設計図は高すぎます、イベント終了まで待って", "that furnishing blueprint is way overpriced, wait until the event ends" },
	{ "今夜は切り上げます、明日の朝仕事があるので、また後で！", "gonna call it a night, work tomorrow morning, catch you guys later!" },
	{ "CP 160到達おめでとう！これでエンド装備を集められますね", "congrats on hitting CP 160! now you can farm endgame gear" },
	{ "詠唱が終わる前にキャスター雑魚を妨害するのを忘れずに", "don't forget to bash the caster add before it finishes its channel" },
}

for _, c in ipairs(JA_CASES) do
	check(c[1], T.TranslateJaToEn(c[1]), c[2])
end

print(string.format("wave52_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
