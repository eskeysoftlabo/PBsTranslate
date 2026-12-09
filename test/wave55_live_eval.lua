-- Wave 55 evaluation suite (Live PS5 Feedback #5):
-- Real-world PS5 screenshots (2 images):
--  1. "Naj farming set GF" -> Naj-Caldeesh + Group Finder (not "よろしくお願いします"/"よい戦いでした")
--  2. "He 100% was yesterday" -> adverbial "100%" ("間違いなく") + elliptical "was" + time adverb
--  3. "He was 1 shotting with whip" -> "1 shotting" -> verb "一撃で倒す" (ing)
--  4. Contextual "in GF" / "listed in GF" / "check GF" = Group Finder (preserving standalone "gf")

dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/engine.lua")
local T = LoadEngine()
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")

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

-- PvE / general cases
T.SetCyrodiilPriority(false)
local PVE_CASES = {
	{ "Naj farming set GF", "ナジ・カルディーシュのセット周回、グループ検索にて" },
	{ "vDSR listed in GF", "vDSRはグループ検索に掲載されています" },
	{ "check GF", "グループ検索を確認してください" },
	{ "gf", "よろしくお願いします" },
	{ "100% worth it, trust me", "100%、やる価値があります、私を信頼してください" },
	{ "that mechanic is not a one shot", "そのギミックは即死攻撃ではありません" },
}
for _, c in ipairs(PVE_CASES) do
	check("[PvE] " .. c[1], T.Translate(c[1]), c[2])
end

-- Cyrodiil cases
T.SetCyrodiilPriority(true)
local CYRO_CASES = {
	{ "He 100% was yesterday", "昨日彼は間違いなくそうでした" },
	{ "He was 1 shotting with whip", "彼はムチで一撃で倒していました" },
	{ "I wonder if they are also banning for other exploits", "他のバグ悪用のために彼らもBANしているかどうか気になります" },
	{ "Naj farming set GF", "ナジ・カルディーシュのセット周回、グループ検索にて" },
	{ "gf", "よい戦いでした" },
}
for _, c in ipairs(CYRO_CASES) do
	check("[Cyro] " .. c[1], T.Translate(c[1]), c[2])
end
T.SetCyrodiilPriority(false)

-- JaToEn Wave 51 spot-checks
local JA_CASES = {
	{ "ナジ・カルディーシュのセット周回、グループ検索にて", "naj farming set gf" },
	{ "グループ検索を確認してください", "check gf" },
	{ "昨日彼は間違いなくそうでした", "he 100% was yesterday" },
	{ "彼はムチで一撃で倒していました", "he was 1 shotting with whip" },
}
for _, c in ipairs(JA_CASES) do
	check("[JaToEn] " .. c[1], T.TranslateJaToEn(c[1]), c[2])
end

print(string.format("wave55_live_eval: %d passed, %d failed", passed, failed))
if failed > 0 then os.exit(1) end
