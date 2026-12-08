-- PB's Translate 1.6.0-dev feature regression suite:
--   * Elongation normalization & SymSpell edit-distance-1 typo recovery
--   * Semantic ontology verb-by-object disambiguation
--   * Separable phrasal verb recombination
--   * Partial-unknown structural parsing (unknown words inside real clauses)
--   * ESO client context & rolling per-channel chat history
--   * Expanded ESO sets/systems & conversational idioms
--
-- Run with Lua 5.4 or LuaJIT: lua test/v16_features.lua

dofile("test/engine.lua")
local T = LoadEngine()

local checks, failures = 0, 0
local function check(ok, label)
	checks = checks + 1
	if not ok then
		failures = failures + 1
		print("FAIL " .. label)
	end
end

local function expect(input, want, expectedUnknown)
	local got, stats = T.Translate(input)
	local unkOk = expectedUnknown == nil or stats.unknown == expectedUnknown
	check(got == want and unkOk,
		string.format("%s -> %s (want %s, unknown=%d)", input, got, want, stats.unknown))
end

-- ---- 1. Elongation normalization & typo correction -----------------------------------
T.ResetContext()
T.SetCyrodiilPriority(false)
expect("plsssss waitttt", "待ってください", 0)
expect("sooooo good", "とてもいい", 0)
expect("noooo we wiped", "いいえ、全滅しました", 0)
expect("thnaks freind", "ありがとう、友達", 0)
expect("waht do you mean?", "どういう意味ですか？", 0)
expect("sory i am realy late", "ごめんなさい、本当に遅いです", 0)
expect("becuase we need a tamk", "私たちにタンクが必要ですから", 0)
expect("hesler is down", "ヒーラーは倒れています", 0)
expect("PLSSSSS WAITTTT", "待ってください", 0)
expect("WAHT DO YOU MEAN?", "どういう意味ですか？", 0)

-- Foreign text, gibberish, mixed-case proper names, and user entries must never be mangled.
expect("Ich habe keine Zeit heute", "Ich habe keine Zeit heute")
check(T.Translate("heal ZqxvPlayer"):find("ZqxvPlayer", 1, true) ~= nil, "proper name not typo-corrected")
T.SetUserEntries({ helar = "n:ユーザー固有名" })
check(T.Translate("helar") == "ユーザー固有名", "user dictionary beats typo correction")
T.SetUserEntries({})

-- ---- 2. Semantic ontology verb-by-object disambiguation ------------------------------
expect("what set do you run?", "どんなセットを使いますか？", 0)
expect("I run oakensoul", "オーケンソウルを使います", 0)
expect("I am running spell power cure", "スペルパワーキュアを使っています", 0)
expect("drop the quest", "クエストを破棄してください", 0)
expect("drop group", "グループを抜けてください", 0)
expect("don't drop block", "ブロックを切らさないでください", 0)
expect("drop ballista", "バリスタを設置してください", 0)
expect("pop ult now", "今アルティメットを発動してください", 0)
expect("pop a potion", "ポーションを使ってください", 0)
expect("the queue popped", "キューはマッチしました", 0)
expect("don't pull the boss", "ボスを釣らないでください", 0)
expect("I am farming pillar of nirn", "ニルンの柱を集めています", 0)
expect("I am farming leads", "手がかりを集めています", 0)
expect("swap your bar", "バーを切り替えてください", 0)
expect("we need to swap tank", "タンクを交代する必要があります", 0)
expect("I rolled a tank", "タンクを作りました", 0)

-- ---- 3. Separable phrasal verb recombination -----------------------------------------
expect("pick it up", "それを拾ってください", 0)
expect("I picked it up", "それを拾いました", 0)
expect("figure it out", "それを理解してください", 0)
expect("I figured it out", "それを理解しました", 0)
expect("turn it off", "それを消してください", 0)
expect("turn it on", "それをつけてください", 0)
expect("set it up", "それを準備してください", 0)
expect("look it up", "それを調べてください", 0)
expect("check this out", "これを確認してください", 0)
expect("give it back", "それを返してください", 0)
expect("put it away", "それをしまってください", 0)
expect("put it on the table", "テーブルにそれを置いてください", 0)
expect("wake me up", "私を起こしてください", 0)
expect("burn it down", "それを一気に倒してください", 0)

-- ---- 4. Unknown words preserved inside full syntax trees -----------------------------
expect("I killed the flurble yesterday", "昨日flurbleを倒しました", 1)
expect("do you know where xynode is", "xynodeがどこにいるか知っていますか", 1)
expect("we are farming oakenfold in this dungeon", "このダンジョンでoakenfoldを周回しています", 1)

-- ---- 5. Colloquial contractions, idioms & expanded ESO terms -------------------------
expect("lemme see it", "それを見せてください", 0)
expect("gimme a sec", "ちょっと待ってください", 0)
expect("yall ready?", "みんなは準備ができていますか？", 0)
expect("makes sense", "なるほど", 0)
expect("that makes sense", "なるほど", 0)
expect("no wonder we wiped", "どうりで、全滅しました", 0)
expect("worth it", "やる価値があります", 0)
expect("not worth it", "割に合いません", 0)
expect("just in case", "念のため", 0)
expect("my game froze", "ゲームがフリーズしました", 0)
expect("good call", "いい判断です", 0)
expect("lf2m vdsr", "あと2人募集、vDSR", 0)
expect("let's do infinite archive", "無限のアーカイブをしましょう", 0)
expect("WTS 14 Nowhere keys, WTS 2 perfect roe PMO", "14個のどこにもない宝物庫の鍵を売ります、2個の完璧な魚卵を売ります、希望価格をささやいてください", 0)
expect("WTS 14 Nowhere keys, WTS 2 perfect roe", "14個のどこにもない宝物庫の鍵を売ります、2個の完璧な魚卵を売ります", 0)
expect("WTS 2 perfect roe 40k ea", "2個の完璧な魚卵を1個40kで売ります", 0)
expect("WTS 2 perfect roe 80k for all", "2個の完璧な魚卵を合計80kで売ります", 0)
expect("WTB 20 columbine", "20個のコロンバインを買います", 0)

-- ---- 6. ESO live context & rolling per-channel conversation history ------------------
T.ResetContext()
T.SetContext({ channel = "zone" })
T.RecordChatContext("zone", "lf1m vss need tank", "vSS、あと1人募集")
expect("me", "参加希望です（私）", 0)
expect("i can", "私できます", 0)
expect("inv", "招待お願いします", 0)
expect("full", "満員です", 0)
expect("pc", "相場確認", 0)

T.RecordChatContext("zone", "wts dreugh wax 50k", "売りたいです")
expect("how much", "いくらですか", 0)
expect("deal", "取引成立です", 0)
expect("sold", "売れました", 0)
expect("pass", "今回は見送ります", 0)

T.ResetContext()
T.SetContext({ channel = "party", inDungeon = true, inCombat = true })
expect("r", "準備OK", 0)
expect("rdy?", "準備できていますか？", 0)

-- User dictionary overrides contextual short replies too.
T.SetUserEntries({ r = "x:ユーザーR" })
expect("r", "ユーザーR", 0)
T.SetUserEntries({})
T.ResetContext()

print(string.format("v1.6 features: %d checks, %d failures", checks, failures))
if failures > 0 then os.exit(1) end
