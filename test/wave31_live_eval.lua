-- Wave 31 Live Console Feedback evaluation suite:
-- Real PS5 ESO Cyrodiil zone chat lines + generalized patterns:
--  1. "'s" contraction -> "is" ("cyro's still broken", "server's lagging", "boss's dead")
--  2. Elongated "soooo" conversational filler ("それで", not "だから")
--  3. Leading "weelax/relax/chill <subj clause>" ("Weelax its Sam")
--  4. "give/gives a f/shit/damn" -> "care" (never "f" -> "ご愁傷様")
--  5. "hit/hits/crit for <50k/30k>" -> "deal <N> damage" ("50kのダメージを与える")
--  6. Sarcastic "<NP/Adj> much?" ("Attention seeker much?")
--  7. Contrastive "Not <X> its <Y>" ("Not how hard its how many light attacks", "Not my fault its the lag")
--  8. Cyrodiil faction disambiguation ("dc or ep" -> faction, not disconnect) & contextual "dom" -> "制圧する"
--  9. Real-chat idioms ("ebbs and flows", "hang your head in shame", "get attention", "cheatings", "timing purge")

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
	-- Exact live PS5 Cyrodiil zone chat lines
	{ "Cyro ebs and flows a few more hours dc or ep will dom map", "シロディールは行ったり来たりします、あといくつかの時間、ダガーフォール・カバナントかエボンハート・パクトはマップを制圧します" },
	{ "Weelax its Sam", "落ち着いて、それはSamです" },
	{ "Timing purge", "タイミングを合わせた浄化" },
	{ "Attention seeker much?", "かまってちゃんすぎじゃないですか？" },
	{ "complaining about cheatings to get attenotion", "注目を浴びるためにチートに文句を言っています" },
	{ "Nobody gives a f how u hit for 50k with your light attack", "誰もあなたの軽攻撃であなたがどうやって50kのダメージを与えるか気にしません" },
	{ "Hang your head in shame", "恥を知ってください" },
	{ "soooo cyro's still broken...right?", "それで、シロディールはまだ壊れています。そうですね？" },
	{ "Not how hard its how many light attacks", "どれくらい強いかではなく、軽攻撃が何回かです" },
	{ "Always", "いつも" },

	-- Generalized coverage of the same root causes
	{ "my bow proc hits for 30k in PvP", "私の弓プロックはPvPで30kのダメージを与えます" },
	{ "server's lagging hard tonight", "今夜サーバーは一生懸命ラグっています" },
	{ "boss's dead, grab loot", "ボスは死んでいます、戦利品を掴んでください" },
	{ "I do not give a shit about leaderboards", "ランキングについて気にしません" },
	{ "Not my fault its the lag", "私の欠点ではなく、ラグです" },
}

for _, c in ipairs(CASES) do
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
end

-- Live PS5 Cyrodiil batch 2 (with Cyrodiil priority enabled, matching live Cyrodiil zone)
T.SetCyrodiilPriority(true)
local CYRO_CASES = {
	{ "Inner 49 arri", "内門49アリウス砦" },
	{ "damn they finally got me at ray... im not even on my tank xD", "くそ、彼らはついにレイレス砦で私を倒しました。タンクキャラですらありません、(笑)" },
	{ "Xfg", "グループを探しています" },
	{ "If no ad pull up im logging", "もしアルドメリ・ドミニオンが来なかったら、ログアウトしています" },
	{ "Those ep so wipeable at arri", "それらのエボンハート・パクトはアリウス砦でとても全滅させられそうです" },
	{ "Ye its shoo n his group", "うん、それはshooと彼のグループです" },
	{ "Chals prepped 4 red looks like", "チャルマン砦はパクトには準備済みみたいですね" },
	{ "Alesw also lit", "アレスウェル砦も攻撃されています" },
	{ "X", "グループを探しています" },
	{ "x pls", "グループを探しています" },
	{ "Roes lit", "ローベック砦は攻撃されています" },
	{ "this lag so bad", "このラグはとても悪いです" },
	{ "im logging", "ログアウトしています" },
}
for _, c in ipairs(CYRO_CASES) do
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
end
T.SetCyrodiilPriority(false)

print(string.format("wave31_live_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
