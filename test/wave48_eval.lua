-- Wave 48 evaluation suite (Cycles 466-475):
--  466. Housing & permissions ("decorator permissions", "primary home", "guild hall", "cozy vibe")
--  467. Antiquities & scrying ("antiquity lead", "dig site", "golden lead", "treasure chest", "scrying and excavation")
--  468. Fashion & companions ("your outfit looks sick" -> かっこよさそうです, "companion rapport", "companion gear trait")
--  469. Solo arenas ("flawless run", "essence buffs", "vet Maelstrom Arena", "Vateshran Hollows")
--  475. Ja -> En outgoing chat (Wave 44)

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
	{ "I finally maxed out companion rapport with Ember!", "ついにエンバーでコンパニオン親密度を最大まで上げました！" },
	{ "Does anyone know where the antiquity lead for Oakensoul drops?", "誰か、オーケンソウル用の古遺物の手がかりがどこでドロップするか知っていますか？" },
	{ "I am leveling scrying and excavation in Artaeum right now", "今すぐアルテウムで占術と発掘をレベル上げしています" },
	{ "Where is the dig site for this golden lead?", "発掘現場はどこにこの金色の手がかりのためにありますか？" },
	{ "Can you give me decorator permissions so I can place this furnishing?", "装飾権限をもらえますか？そうすればこの家具を置けます？" },
	{ "Feel free to visit my primary home anytime, it is open to all guildies!", "気軽に私の本宅を訪れてください、いつでもどうぞ、それはすべてのギルドメンバーに空いています！" },
	{ "What dye is that on your chest motif? Your outfit looks sick!", "それはあなたの胴スタイルでどんな染料ですか？あなたの外見はかっこよさそうです！" },
	{ "Just finished my first flawless run in vet Maelstrom Arena!", "ちょっとベテランメイルストローム・アリーナで私の最初のノーデス完璧クリアを終わらせました！" },
	{ "Vateshran Hollows is way easier once you grab all the essence buffs", "あなたがすべてのエッセンスバフを掴むとき、ヴァテシュラン洞窟ははるかにもっと簡単です" },
	{ "Which companion gear trait is best for a healer companion?", "どのコンパニオン装備特性がヒーラーコンパニオンに一番向いていますか？" },
	{ "Love the lighting in your guild hall, super cozy vibe!", "あなたのギルドホールの光が大好きです、すごい居心地がいい雰囲気！" },
	{ "I got the rare lead from a treasure chest on my first try!", "宝箱から最初の挑戦でレアな手がかりを手に入れました！" },
}

for _, c in ipairs(CASES) do
	check(c[1], T.Translate(c[1]), c[2])
end

-- Cycle 475: Ja -> En outgoing chat (Wave 44)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "ついにエンバーとのコンパニオン親密度が最大になりました！", "I finally maxed out companion rapport with Ember!" },
	{ "オーケンソウルの古遺物の手がかりはどこで落ちますか", "where does the antiquity lead for Oakensoul drop?" },
	{ "今アルテウムで占術と発掘のレベル上げをしています", "leveling scrying and excavation in Artaeum right now" },
	{ "この金色の手がかりの発掘現場はどこですか", "where is the dig site for this golden lead?" },
	{ "この家具を置けるように装飾権限をもらえますか", "can you give me decorator permissions so I can place this furnishing?" },
	{ "いつでも本宅に遊びに来てください、ギルドメンバー全員歓迎です", "feel free to visit my primary home anytime, open to all guildies!" },
	{ "その胴スタイルの染料は何ですか？外見めちゃくちゃかっこいい！", "what dye is that on your chest motif? your outfit looks sick!" },
	{ "ベテランメイルストロームで初のノーデス完璧クリア達成！", "just finished my first flawless run in vet Maelstrom Arena!" },
	{ "ヴァテシュラン洞窟はエッセンスバフを集めるとずっと楽です", "Vateshran Hollows is way easier once you grab the essence buffs" },
	{ "最初の挑戦で宝箱からレアな手がかりが出ました！", "I got the rare lead from a treasure chest on my first try!" },
}

for _, c in ipairs(JA_CASES) do
	check(c[1], T.TranslateJaToEn(c[1]), c[2])
end

print(string.format("wave48_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
