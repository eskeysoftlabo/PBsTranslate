-- Wave 58 evaluation suite (1.9.2, game-sense polysemy)
--  Wave 58 (1.9.2): one English word, two game meanings -- stack / pull / run / drop / proc / scale / over and under a number.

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
	{ "stack on me at the flag", "私のところに旗で固まってください" },
	{ "dont stack in the ram aoe", "破城槌の範囲攻撃の中で固まらないでください" },
	{ "my weapon damage stacks with major brutality", "私の武器ダメージは残忍(強)と重複します" },
	{ "dont pull the guards", "NPC衛兵を釣らないでください" },
	{ "he pulled a stam nb off the wall", "彼は壁からスタミナナイトブレードを引きずり下ろしました" },
	{ "we ran them off the bridge", "橋から彼らを追い払いました" },
	{ "run to the back door", "裏門に走ってください" },
	{ "clear the flags first", "先に旗をクリアしてください" },
	{ "my set procced on 5 people", "私のセットは5人で発動しました" },
	{ "this set scales with max health", "このセットは最大体力に応じて強くなります" },
	{ "cyro scaling is broken", "シロディールスケーリングは壊れています" },
	{ "can someone carry the scroll", "誰か、星霜の書を運んでもらえますか" },
	{ "drop camp at the mile gate", "mile門に前線キャンプを設置してください" },
	{ "the keep dropped to 50 percent", "砦は50パーセントに下がりました" },
	{ "my fps drops in big fights", "私のFPSは大きい戦いで下がります" },
	{ "over 30k crits in pvp", "PvPに30k超えのクリティカル" },
	{ "he has under 20k health", "彼は20k未満の体力を持っています" },
	{ "the bomb hit for over 60k", "爆撃は60k超えのダメージを与えました" },
	{ "their healer is over 50k hp", "彼らのヒーラーはHP50k超えです" },
	{ "burst him under 50 percent", "彼を50パーセント未満で瞬間火力で削ってください" },
	{ "were down 3 keeps", "砦×3を失いました" },
	{ "they are over the wall", "彼らは壁の向こうにいます" },
	{ "cast it over the wall", "壁の向こうにそれを唱えてください" },
	{ "stay under the bridge", "橋の下にいてください" },
	{ "she outheals everything", "彼女は全部を回復量で上回ります" },
	{ "the nb keeps cloaking", "ナイトブレードは透明化し続けます" },
	{ "they cant hold the door", "彼らは門を守れません" },
	{ "hold the res until we come", "私たちが来るまで、資源を守ってください" },
}

local NORMAL_CASES = {
	{ "stack on the boss", "ボスに固まってください" },
	{ "we cleared it in under 20 minutes", "20分未満でそれをクリアしました" },
	{ "the boss has over 50 million hp", "ボスは5000万以上のHPを持っています" },
	{ "It was over 33k", "それは33k超えでした" },
	{ "he hit for over 30k", "彼は30k超えのダメージを与えました" },
	{ "the fight is over", "戦いは終わっています" },
}

T.SetCyrodiilPriority(true)
for _, c in ipairs(CYRO_CASES) do check("[Cyro] " .. c[1], T.Translate(c[1]), c[2]) end
T.SetCyrodiilPriority(false)
for _, c in ipairs(NORMAL_CASES) do check(c[1], T.Translate(c[1]), c[2]) end

print(string.format("wave58_eval: %d passed, %d failed", passed, failed))
if failed > 0 then os.exit(1) end
