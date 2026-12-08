-- Wave 33 evaluation suite (Cycles 316-325 — Real-World Zone Chat, Siege, Banter & Balance Meta):
--  316. Zone chat LFG/share shorthand ("any1 got a spare spot", "can u share the daily quest pls?")
--  317. Cyrodiil siege & breach calls ("outer wall breached at chal", "keep is safe now")
--  318. PvP banter & reactions ("ez clap", "got steamrolled", "get rekt", "got clapped", "go touch grass")
--  319. Informal copula-less questions & expressions ("where u at?", "u coming to the trial tonight?", "what u doing after pledges?", "it be like that sometimes", "fair play", "clean gank")
--  320. Balance & Meta Talk ("beam build", "overtuned", "gutted that proc set" + anti-duplicate でで fix, "stat stick" + gear tag)
--  325. Ja -> En outgoing chat (Wave 29)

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

T.SetCyrodiilPriority(true)
local CASES = {
	-- Cycle 316: Zone chat LFG/share shorthand
	{ "any1 got a spare spot for vDSR?", "誰かがvDSR用の予備の枠を持っていますか？" },
	{ "can u share the daily quest pls?", "デイリークエストを共有してもらえますか？" },

	-- Cycle 317: Cyrodiil siege & breach calls
	{ "outer wall breached at chal, get oils on the breach!", "外壁はチャルマン砦で突破されました、突破口で燃え盛る油を手に入れてください！" },
	{ "keep is safe now, good defense everyone", "今砦は安全です、いい防衛、みんな" },

	-- Cycle 318: PvP banter & reactions
	{ "ez clap, they just got steamrolled at the bridge", "楽勝、彼らはちょうど橋で圧倒されました" },
	{ "haha get rekt, that bomber got clapped instantly", "(笑)、ざまあみろ、そのボマーは即座に叩きのめされました" },
	{ "go touch grass", "たまには外に出なよ" },

	-- Cycle 319: Informal copula-less questions & expressions
	{ "where u at? we are waiting at the wayshrine", "あなたはどこですか？ウェイシュラインで待っています" },
	{ "u coming to the trial tonight?", "今夜試練に来ていますか？" },
	{ "what u doing after pledges?", "誓約の後で何をしていますか？" },
	{ "it be like that sometimes, do not sweat it", "そういう時もありますよ、気にしないで" },
	{ "fair play, that was a super clean gank", "ナイスプレイ、それはすごいきれいな奇襲でした" },

	-- Cycle 320: Balance & Meta Talk
	{ "Arcanist beam build is still overtuned in PvE trials", "アルカニストビームビルドはPvE試練でまだ強すぎる調整です" },
	{ "They completely gutted that proc set in the last patch", "彼らは完全にその条件で効果が発動するセットを前回のパッチで徹底的に弱体化しました" },
	{ "Most players run a stat stick on their front bar now", "今ほとんどのプレイヤーが彼らの表バーに能力値を得るための装備を使います" },
}

for _, c in ipairs(CASES) do
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
end
T.SetCyrodiilPriority(false)

-- Cycle 325: Ja -> En outgoing chat (Wave 29)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "チャルマンの外壁が突破されました", "outer wall breached at chal" },
	{ "砦はもう安全です、ナイス防衛", "keep is safe now, good defense" },
	{ "橋で敵を圧倒しました", "they got steamrolled at the bridge" },
	{ "そのボマー即座に倒されましたね", "that bomber got clapped instantly" },
	{ "今どこにいますか、祠で待っています", "where u at? waiting at the wayshrine" },
	{ "今夜の試練に参加しますか？", "u coming to the trial tonight?" },
	{ "誓約の後で何をしますか？", "what u doing after pledges?" },
	{ "そういう時もありますよ、気にしないで", "it be like that sometimes, don't sweat it" },
	{ "ナイスプレイ、きれいな奇襲でした", "fair play, super clean gank" },
	{ "アルカニストのビームビルドまだ強すぎます", "arcanist beam build is still overtuned" },
	{ "前回のパッチでそのセット徹底的に弱体化されました", "they gutted that set in the last patch" },
	{ "表バーにステータス用セットを使っています", "running a stat stick on front bar" },
	{ "ワールドボスのために私にテレポートしてください", "tp to me for the world boss" },
}

for _, c in ipairs(JA_CASES) do
	local got = T.TranslateJaToEn(c[1])
	check(c[1], got, c[2])
end

print(string.format("wave33_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
