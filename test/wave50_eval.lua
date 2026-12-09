-- Wave 50 evaluation suite (Cycles 486-495 — 50-Wave / 500-Cycle Grand Milestone & v1.8.0 Release!):
--  486. Grand cross-domain audit fixes ("anyone down to <V>", "random vet dungeons", "be right back in five minutes", "pulled 110k", "alloy", "get inside", "defenders", "group invite")
--  487. PvE & guild reliability check ("hands down the most fun raid night", "drop rate is less than one percent", "waiting on one last healer", "skip the optional bosses")
--  488. Cyrodiil live audit check ("chal inner breached, everyone get inside and burn the rams", "who has crown? can i get a group invite please, x", "bleakers flagged by yellow, need defenders asap")
--  495. Ja -> En outgoing chat (Wave 46)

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

local PVE_CASES = {
	{ "Anyone down to run daily random vet dungeons for transmute crystals?", "誰か、変性クリスタルのために毎日のランダムベテランダンジョンを周回したいですか？" },
	{ "be right back in five minutes", "5分後にすぐ戻ります" },
	{ "He pulled 110k on a stamina templar!", "彼はスタミナテンプラーで110kを出しました！" },
	{ "That was hands down the most fun raid night we have had all month", "それは文句なしで今月ずっと私たちが持っていた一番楽しいレイドの日でした" },
	{ "I swear the drop rate on this motif page is less than one percent", "本当に誓いますが、このモチーフページのドロップ率は1パーセント未満です" },
	{ "We are just waiting on one last healer before starting the ready check", "準備確認を始める前にただ最後のヒーラー1人を待っているだけです" },
	{ "My inventory is completely full, I need to decon some junk real quick", "私のインベントリは完全にいっぱいです、すぐがらくたを分解する必要があります" },
	{ "Thanks for the invite, porting to the dungeon now!", "招待ありがとう、今ダンジョンにテレポートしています！" },
	{ "Do not worry about the wipe, we are learning the mechanics together", "全滅について心配しないでください、ギミックを一緒に学んでいます" },
	{ "Can we skip the optional bosses or does someone need the quest?", "任意なボスを飛ばしてもいいですか、それとも誰か、クエストが必要ですか？" },
}

T.SetCyrodiilPriority(false)
for _, c in ipairs(PVE_CASES) do
	check(c[1], T.Translate(c[1]), c[2])
end

local CYRO_CASES = {
	{ "chal inner breached, everyone get inside and burn the rams!", "チャルマン砦の内門は突破しました、みんな、中に入ってください、破城槌を燃やしてください！" },
	{ "who has crown? can i get a group invite please, x", "誰がグループリーダーですか？グループ招待を手に入れてもいいですか、グループを探しています" },
	{ "bleakers flagged by yellow, need defenders asap", "ドミニオンで侵入者の基地、占領開始な、防衛者が必要です、至急" },
	{ "gg everyone, fun night in cyro, see you tomorrow!", "皆さんお疲れさまでした、シロディールに楽しい夜、また明日！" },
}

T.SetCyrodiilPriority(true)
for _, c in ipairs(CYRO_CASES) do
	check("[CYRO] " .. c[1], T.Translate(c[1]), c[2])
end
T.SetCyrodiilPriority(false)

-- Cycle 495: Ja -> En outgoing chat (Wave 46)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "変性クリスタル集めにランダムベテランダンジョン行く人いますか", "anyone down to run daily random vet dungeons for transmutes?" },
	{ "予備のワックスか鍛造用合金をTTC相場で売ってくれる人いますか", "anyone have spare wax or alloy to sell for TTC price?" },
	{ "コーヒー淹れて5分後にすぐ戻ります", "gonna grab a quick coffee and be right back in five minutes" },
	{ "彼はスタミナテンプラーで110kを出しました！", "he pulled 110k on a stamina templar!" },
	{ "今月で一番楽しいレイドナイトでした", "hands down the most fun raid night we've had all month" },
	{ "チャルマン砦の内門突破、全員中に入って破城槌を燃やして", "chal inner breached, everyone get inside and burn the rams!" },
	{ "グループリーダーは誰ですか？グループ招待ください、x", "who has crown? can I get a group invite please, x" },
	{ "ブリーカーズがドミニオンに占領開始されました、防衛者急募", "bleakers flagged by yellow, need defenders asap" },
	{ "みんなお疲れ様でした、シロディール楽しかった、また明日！", "gg everyone, fun night in cyro, see you tomorrow!" },
}

for _, c in ipairs(JA_CASES) do
	check(c[1], T.TranslateJaToEn(c[1]), c[2])
end

print(string.format("wave50_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
