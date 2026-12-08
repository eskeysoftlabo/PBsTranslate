-- Wave 35 evaluation suite (Cycles 336-345 — 35-Wave Milestone!):
--  336. Polite guild leadership & raid announcements ("friendly reminder", "give it one more shot", "last pull of the night", "great effort")
--  337. Passive & resultative combat idioms ("got zerged down", "got farmed by a ball group", "got locked out of the boss room")
--  338. Niche ESO Roles & Trial Setups ("EC cro", "Zenkosh DK", "trash setup", "boss setup", "healer one / healer two", "trial ready")
--  339. Guild Raffle & Bank Operations ("grand prize", "one million gold", "raffle winner", "runner up")
--  340. Nuanced comparisons & recommendations ("nothing beats <NP>", "cannot go wrong with <NP>", "hands down the best")
--  345. Ja -> En outgoing chat (Wave 31)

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
	-- Cycle 336: Polite guild leadership & raid announcements
	{ "Friendly reminder, guild raffle tickets are due tonight at 8 pm", "念のためのお知らせ、今夜ギルド抽選会チケットは午後8時に期限です" },
	{ "Let us give it one more shot, this is the last pull of the night", "もう一回挑戦しましょう、これは夜の最後のプルです" },
	{ "Great effort tonight everyone, thanks for coming!", "すごい努力今夜、みんな、来てくれてありがとう！" },

	-- Cycle 337: Passive & resultative combat idioms
	{ "We got zerged down by thirty blues at the milegate", "マイルゲートでカバナント勢30人に大集団で押し潰されました" },
	{ "Our group got farmed by a ball group near Nikel Outpost", "私たちのグループはニケリ基地の近くでボールグループに周回されました" },
	{ "He got locked out of the boss room when the door closed", "扉が閉まったとき、彼はボス部屋から締め出されました" },

	-- Cycle 338: Niche ESO Roles & Trial Setups
	{ "We need an EC cro and a Zenkosh DK for vRG HM", "vRGハードモードのためにECネクロとゼンコシュドラゴンナイトが必要です" },
	{ "Remember to switch from your trash setup to your boss setup", "忘れずに雑魚用構成からボス用構成に切り替えてください" },
	{ "My magarc and stamplar are both trial ready", "私のマジカアルカニストとスタミナテンプラーは二人とも試練に出せる状態です" },

	-- Cycle 339: Guild Raffle & Bank Operations
	{ "Grand prize for this week's guild raffle is one million gold!", "今週のギルド抽選会用の特賞は100万ゴールドです！" },
	{ "Congrats to our raffle winner and runner up!", "おめでとう、私たちの抽選会当選者と準優勝に！" },

	-- Cycle 340: Nuanced comparisons & recommendations
	{ "Nothing beats a clean trifecta clear", "きれいなトリフェクタ達成に勝るものはありません" },
	{ "You cannot go wrong with Order's Wrath and Pillar of Nirn", "秩序の怒りとニルンの柱を選んで間違いありません" },
	{ "That mythic is hands down the best option for solo arenas", "その神話アイテムはソロアリーナのために文句なしで一番いいオプションです" },
}

for _, c in ipairs(CASES) do
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
end

-- Cycle 345: Ja -> En outgoing chat (Wave 31)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "もう一回挑戦しましょう、今夜最後のプルです", "let's give it one more shot, last pull of the night" },
	{ "今夜お疲れ様でした、来てくれてありがとう", "great effort tonight everyone, thanks for coming!" },
	{ "マイルゲートで大集団に押し潰されました", "we got zerged down at the milegate" },
	{ "扉が閉まってボス部屋から締め出されました", "got locked out of the boss room when the door closed" },
	{ "ECネクロとゼンコシュDKが必要です", "we need an EC cro and a Zenkosh DK" },
	{ "雑魚用構成からボス用構成に切り替えてください", "switch from your trash setup to your boss setup" },
	{ "試練に出せる状態になっています", "I'm trial ready" },
	{ "今週の抽選会の特賞は100万ゴールドです", "grand prize for this week's raffle is 1 million gold!" },
	{ "抽選会当選者のみなさんおめでとうございます", "congrats to our raffle winners!" },
	{ "秩序の怒りとニルンの柱で間違いありません", "you can't go wrong with Order's Wrath and Pillar of Nirn" },
	{ "文句なしでソロアリーナ最強です", "hands down the best option for solo arenas" },
	{ "念のためのお知らせです、今夜8時締切です", "friendly reminder, deadline is tonight at 8 pm" },
	{ "ポーションを補充して装備を修理してください", "restock potions and repair your gear" },
	{ "専任ヒーラーに変えたら天と地ほどの差でした", "switching to a dedicated healer made a night and day difference" },
}

for _, c in ipairs(JA_CASES) do
	local got = T.TranslateJaToEn(c[1])
	check(c[1], got, c[2])
end

print(string.format("wave35_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
