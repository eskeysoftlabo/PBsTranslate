-- Wave 38 evaluation suite (Cycles 366-375):
--  366. Pull countdowns & pre-pull prep ("countdown in 3 2 1 pull", "3 2 1 pull", "pre-buff", "pre-pot")
--  367. Ult & buff coordination ("horn up in 5 seconds", "call horn", "colo up", "major vuln", "barrier up")
--  368. Target priority & positioning ("swap to execute skills", "hard focus", "turn it away from the group", "stack tight on boss butt")
--  369. Combat reactions & clear calls ("drop block after the heavy attack lands", "good recovery", "clean clear")
--  375. Ja -> En outgoing chat (Wave 34)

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
	-- Cycle 366: Pull countdowns & pre-pull prep
	{ "Countdown in 3 2 1 pull!", "カウントダウン 3、2、1、プル！" },
	{ "3 2 1 pull!", "3、2、1、プル！" },
	{ "Everyone pre-buff and pre-pot before the pull", "みんな、事前バフをかけてください、プルの前に事前ポーションを使ってください" },
	{ "Ult dump on 3, drop colo and warhorn together", "3でアルティメットを一斉に使ってください、コロッサスと角笛を一緒に撃ってください" },

	-- Cycle 367: Ult & buff coordination
	{ "Hold ults for the next burn phase", "次の集中攻撃フェーズのためにアルティメットを温存してください" },
	{ "Save horn for execute, barrier is up if needed", "処刑フェーズのために角笛を温存してください、障壁は発動しています、必要なら" },
	{ "Horn up in 5 seconds, call horn when ready", "角笛はあと5秒で使用可能、角笛を準備ができたらコールしてください" },
	{ "Colo up, major vuln on boss now!", "コロッサス使用可能、ボスに脆弱(強)今！" },

	-- Cycle 368: Target priority & positioning
	{ "Swap to execute skills at 25 percent", "処刑スキルに25パーセントで切り替えてください" },
	{ "Ignore adds and burn boss, cleave them down", "追加の敵は無視、ボスに火力を集中、彼らを範囲攻撃で削ってください" },
	{ "Hard focus the healer add first, then cleave the boss", "先に回復雑魚を集中攻撃してください、それから、ボスを範囲攻撃してください" },
	{ "Pull boss to the corner and turn it away from the group", "角にボスを釣ってください、グループからそれの向きをそらしてください" },
	{ "Stack tight on boss butt for heals and combat prayer", "ボスの背後で回復と戦いの祈りのためにぴったり密集してください" },

	-- Cycle 369: Combat reactions & clear calls
	{ "Do not stand behind the tank, watch out for the cleave", "タンクの後ろに立たないでください、範囲巻き込み攻撃に気をつけてください" },
	{ "Everyone drop block after the heavy attack lands", "重攻撃が着弾した後で、みんな、ブロックを解除してください" },
	{ "Roll dodge the red cone or you will get one shot", "赤い扇状攻撃をロール回避してください、さもないと一撃で倒されます" },
	{ "Good recovery everyone, clean clear!", "ナイスリカバリー、みんな、綺麗なクリア！" },
}

for _, c in ipairs(CASES) do
	check(c[1], T.Translate(c[1]), c[2])
end

-- Cycle 375: Ja -> En outgoing chat (Wave 34)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "カウントダウン3、2、1、プル！", "countdown in 3 2 1 pull!" },
	{ "プルの前に全員事前バフと事前ポーションをお願いします", "everyone pre-buff and pre-pot before the pull" },
	{ "3でアルティメット一斉投入、コロッサスと角笛を同時に", "ult dump on 3, drop colo and warhorn together" },
	{ "次のバーンフェーズまでアルティメットを温存して", "hold ults for the next burn phase" },
	{ "角笛はあと5秒で使用可能です、準備できたらコールして", "horn up in 5 seconds, call horn when ready" },
	{ "コロッサス使用可能、ボスに脆弱(強)入りました", "colo up, major vuln on boss now!" },
	{ "25パーセントで処刑スキルに切り替えてください", "swap to execute skills at 25 percent" },
	{ "回復雑魚を先に集中攻撃して、そのあとボスを範囲攻撃で", "hard focus the healer add first, then cleave the boss" },
	{ "ボスを角に釣ってグループと逆向きにしてください", "pull boss to the corner and turn it away from the group" },
	{ "戦いの祈りのためにボスの背後にぴったり密集して", "stack tight on boss butt for heals and combat prayer" },
	{ "重攻撃が着弾したらブロックを解除してください", "drop block after the heavy attack lands" },
	{ "みんなナイスリカバリー、綺麗なクリアでした！", "good recovery everyone, clean clear!" },
}

for _, c in ipairs(JA_CASES) do
	check(c[1], T.TranslateJaToEn(c[1]), c[2])
end

print(string.format("wave38_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
