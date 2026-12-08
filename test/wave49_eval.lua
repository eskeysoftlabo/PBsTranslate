-- Wave 49 evaluation suite (Cycles 476-485):
--  476. Supposition & realization ("It is no wonder <cl>", "No wonder <cl>", "What if <cl>", "If only <cl>", "as if <cl>")
--  477. Concession & precaution ("despite", "regardless of", "just in case", "in case", "either way", "even though")
--  478. Conversational idioms & phrasals ("fair enough", "sounds like a plan", "wait up", "keep up with", "catch up with", "for real though", "improved a ton")
--  485. Ja -> En outgoing chat (Wave 45)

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
	{ "No wonder we wiped, nobody was interrupting the caster!", "どうりで、全滅しました、誰も詠唱敵を妨害していませんでした！" },
	{ "It is no wonder this set is so expensive on guild traders", "どうりでこのセットはギルドトレーダーでとても高いわけです" },
	{ "What if we run three healers for the hard mode prog?", "もし私たちがハードモード攻略練習のためにヒーラー3人を編成したらどうですか？" },
	{ "If only I had one more transmute crystal to reconstruct this ring!", "私がこの指輪を再構築するためにあと1つの変性クリスタルを持っていたといいのに！" },
	{ "We cleared on the first try despite the server lag", "最初の挑戦でサーバーラグにもかかわらずクリアしました" },
	{ "Regardless of your class, anyone can join our normal trials", "あなたのクラスに関係なく、誰かが私たちのノーマル試練に参加できます" },
	{ "Bring extra soul gems just in case someone dies during execute", "誰かが処刑フェーズの間死ぬ場合に備えて、追加の魂石を持ってきてください" },
	{ "Slot a self heal in case the healer goes down", "ヒーラーが落ちる場合に備えて、自己回復をセットしてください" },
	{ "Either way, we still get the weekly coffer after clearing", "どちらでも、クリアした後にまだ毎週の保管箱を手に入れます" },
	{ "Fair enough, let us try your strategy on the next pull", "なるほど、次のプルであなたの戦略を試しましょう" },
	{ "Sounds like a plan, see you in Discord in ten minutes!", "いいですね、そうしましょう、10分のDiscordでまた会いましょう！" },
	{ "Wait up, I cannot keep up with your mount speed!", "待って、あなたの騎乗速度についていけません！" },
	{ "I am trying to catch up with the main story quest before the next chapter", "次のチャプターの前にメインストーリークエストに追いつこうとしています" },
	{ "For real though, that was the cleanest bridge phase I have ever seen", "本当にマジで、それは今までで一番きれいな橋フェーズでした" },
	{ "Even though we wiped twice, everyone improved a ton tonight", "私たちが2回全滅したのに、今夜みんなは大幅に上達しました" },
	{ "He talks as if he has never wiped on a boss before", "まるで以前彼がボスで全滅したことがないかのように、彼は話します" },
}

for _, c in ipairs(CASES) do
	check(c[1], T.Translate(c[1]), c[2])
end

-- Cycle 485: Ja -> En outgoing chat (Wave 45)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "どうりで全滅したわけです、誰も詠唱敵を妨害していませんでした", "no wonder we wiped, nobody was interrupting the caster!" },
	{ "どうりでこのセットはギルドトレーダーでとても高いわけです", "it's no wonder this set is so expensive on guild traders" },
	{ "ハードモード練習でヒーラー3人編成にしたらどうでしょう", "what if we run three healers for the hard mode prog?" },
	{ "サーバーラグにもかかわらず初回でクリアしました", "we cleared on the first try despite the server lag" },
	{ "クラスに関係なく誰でもノーマル試練に参加できます", "regardless of your class, anyone can join our normal trials" },
	{ "処刑フェーズで誰か死んだ場合に備えて魂石を余分に持ってきて", "bring extra soul gems just in case someone dies during execute" },
	{ "いいですね、そうしましょう、10分後にDiscordで！", "sounds like a plan, see you in Discord in ten minutes!" },
	{ "待って、あなたの騎乗速度についていけません！", "wait up, I can't keep up with your mount speed!" },
	{ "次のチャプターの前にメインストーリーに追いつこうとしています", "trying to catch up with the main story before the next chapter" },
	{ "2回全滅したのに、今夜みんな大幅に上達しましたね", "even though we wiped twice, everyone improved a ton tonight" },
}

for _, c in ipairs(JA_CASES) do
	check(c[1], T.TranslateJaToEn(c[1]), c[2])
end

print(string.format("wave49_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
