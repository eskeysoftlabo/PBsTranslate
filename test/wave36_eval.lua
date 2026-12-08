-- Wave 36 evaluation suite (Cycles 346-355):
--  346. Idiomatic mastery & close calls ("for the life of me", "get <NP> down", "cut it close", "one second left on the timer", "call it quits")
--  347. Trial tether & puzzle mechanics ("tether mechanic", "get tethered", "run apart", "break the tether", "pressure plate", "rune pads", "conduit")
--  348. Combat channel & safety calls ("interrupt the channel", "heals to full", "play it safe", "get greedy")
--  349. Console & guild recruitment ("no dues", "new player friendly", "all levels welcome", "drop your gamertag", "whisper for invite", "endgame guild")
--  350. Flexible role willingness ("whatever works for <NP>", "be down to <V>" without STATUS_WORDS splitting before "to")
--  355. Ja -> En outgoing chat (Wave 32)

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
	-- Cycle 346: Idiomatic mastery & close calls
	{ "For the life of me, I cannot get this weaving rhythm down", "どうしても、このウィービングのリズムをマスターできません" },
	{ "I finally got the rotation down", "ついにスキル回しをマスターしました" },
	{ "That was cutting it really close, one second left on the timer!", "それは本当にギリギリでした、タイマーは残り1秒！" },
	{ "We cut it close on the last boss", "最終ボスでギリギリになりました" },
	{ "Let us call it quits for tonight", "今夜切り上げましょう" },

	-- Cycle 347: Trial tether & puzzle mechanics
	{ "As long as nobody dies on the tether mechanic, we get the trifecta", "誰もテザーギミックで死なない限り、トリフェクタを手に入れます" },
	{ "If you get tethered to another player, run apart to break the tether", "もし別のプレイヤーにテザーで繋がれていたら、テザーを切るために離れて走ってください" },
	{ "Everyone stand on your assigned pressure plate and match the mirrors", "みんな、割り当てられた感圧板に立ってください、鏡に合ってください" },
	{ "Step on the rune pads to activate the conduit", "導管を作動させるためにルーンパネルを踏んでください" },

	-- Cycle 348: Combat channel & safety calls
	{ "Interrupt the channel right away or the boss heals to full", "すぐに詠唱を妨害してください、さもないとボスは全回復します" },
	{ "Let us play it safe on execute and not get greedy", "処刑フェーズで安全策を取りましょう、欲張らないでください" },

	-- Cycle 349: Console & guild recruitment
	{ "Active social guild recruiting! No dues, new player friendly, all levels welcome!", "募集している活発な交流ギルド！会費なし、初心者歓迎、全レベル歓迎！" },
	{ "Drop your gamertag or whisper for invite to join our endgame guild", "ゲーマータグを教えてください、さもないと私たちのエンドゲームギルドに参加するために招待希望とささやいてください" },

	-- Cycle 350: Flexible role willingness
	{ "Whatever works for the group, I am down to tank or heal", "グループに合う方で大丈夫です、喜んでタンクをします、それとも回復してください" },
	{ "I am down to run it again", "喜んでまたそれを周回します" },
	{ "Whatever works", "何でも大丈夫です" },
}

for _, c in ipairs(CASES) do
	check(c[1], T.Translate(c[1]), c[2])
end

-- Cycle 355: Ja -> En outgoing chat (Wave 32)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "どうしてもウィービングのリズムが掴めません", "for the life of me, I can't get this weaving rhythm down" },
	{ "処刑フェーズは安全策を取って欲張らないようにしましょう", "let's play it safe on execute and not get greedy" },
	{ "本当にギリギリでした、タイマー残り1秒でした", "that was cutting it really close, one second left on the timer!" },
	{ "今夜はここで切り上げましょう", "let's call it quits for tonight" },
	{ "すぐに詠唱を妨害して、さもないとボスが全回復します", "interrupt the channel right away or the boss heals to full" },
	{ "テザーで繋がれたら離れて走って切ってください", "if you get tethered, run apart to break the tether" },
	{ "割り当てられた感圧板に立ってください", "stand on your assigned pressure plate" },
	{ "ルーンパネルを踏んで導管を作動させてください", "step on the rune pads to activate the conduit" },
	{ "会費なし、初心者歓迎、全レベル歓迎です", "no dues, new player friendly, all levels welcome!" },
	{ "ゲーマータグを教えるか招待希望とささやいてください", "drop your gamertag or whisper for invite" },
	{ "グループに合う方で大丈夫です、タンクでもヒーラーでもやります", "whatever works for the group, I'm down to tank or heal" },
}

for _, c in ipairs(JA_CASES) do
	check(c[1], T.TranslateJaToEn(c[1]), c[2])
end

print(string.format("wave36_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
