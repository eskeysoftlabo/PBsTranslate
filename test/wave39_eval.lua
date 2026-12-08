-- Wave 39 evaluation suite (Cycles 376-385):
--  376. Contrast & preference ("would rather tank than heal", "compared to", "as opposed to")
--  377. Conversational discourse markers ("speaking of which", "that reminds me", "for the record", "to be fair", "to put it simply", "by the way", "all things considered", "needless to say", "as far as I can tell")
--  378. Temporal & deadline idioms ("a long time coming", "worth the wait", "about [damn] time <clause>", "bids close in two hours")
--  379. Fallback & caution idioms ("at the very least", "if all else fails", "take it with a grain of salt", "hits live", "feed my horse")
--  385. Ja -> En outgoing chat (Wave 35)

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
	-- Cycle 376: Contrast & preference
	{ "I would rather tank than heal on this boss", "このボスで回復よりむしろタンクをします" },
	{ "This build is way tankier compared to the old meta", "このビルドは古い流行と比べてはるかにもっと硬いです" },
	{ "We need more single target damage as opposed to AoE here", "ここで範囲攻撃ではなくもっと単体ダメージが必要です" },

	-- Cycle 377: Conversational discourse markers
	{ "Speaking of which, did anyone get the new lead yet?", "そういえば、誰かまだ新しい手がかりを手に入れましたか？" },
	{ "That reminds me, I need to feed my horse before logging off", "それで思い出しましたが、ログアウトする前に馬に餌をやる必要があります" },
	{ "For the record, I warned everyone about the nerf last month", "念のため言っておくと、先月弱体化についてみんなに警告しました" },
	{ "To be fair, the new trial is actually super fun once you learn it", "公平に言うと、あなたがそれを学ぶとき、新しい試練は実はすごい楽しみです" },
	{ "To put it simply, just stay out of the red circles", "簡単に言うと、ちょっと赤い範囲から離れてください" },
	{ "All things considered, our first prog night went pretty well", "すべてを考慮すると、私たちの最初の攻略練習の日がかなり上手に行きました" },
	{ "Needless to say, we wiped on the first pull", "言うまでもなく、最初のプルで全滅しました" },
	{ "As far as I can tell, the server is finally stable again", "見たところ、サーバーはまたついに安定しています" },

	-- Cycle 378: Temporal & deadline idioms
	{ "That clear was a long time coming, totally worth the wait!", "そのクリアは念願の瞬間でした、完全に待った甲斐がありました！" },
	{ "About damn time they fixed the stuck in combat bug!", "やっと彼らは戦闘状態が解けないバグを直しました！" },
	{ "About time we cleared that boss!", "やっとそのボスをクリアしました！" },
	{ "By the way, guild trader bids close in two hours", "ところで、ギルドトレーダー入札は2時間後に締め切られます" },

	-- Cycle 379: Fallback & caution idioms
	{ "At the very least, grab your daily event tickets before reset", "少なくとも、リセットの前に毎日のイベントチケットを掴んでください" },
	{ "If all else fails, we can just slot a shield and power through", "どうにもならなければ、ちょうど盾をセットできます、力で押し切れます" },
	{ "Take it with a grain of salt, nothing is final until it hits live", "話半分に聞いてください、それが本サーバーに実装されるまで、何も最終ではありません" },
}

for _, c in ipairs(CASES) do
	check(c[1], T.Translate(c[1]), c[2])
end

-- Cycle 385: Ja -> En outgoing chat (Wave 35)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "このボスはヒーラーよりタンクをやりたいです", "I'd rather tank than heal on this boss" },
	{ "ここでは範囲攻撃ではなく単体ダメージがもっと必要です", "we need more single target damage as opposed to AoE here" },
	{ "それで思い出した、ログアウト前に馬に餌をあげなきゃ", "that reminds me, I need to feed my horse before logging off" },
	{ "念のため言っておくと、先月弱体化について警告しましたよ", "for the record, I warned everyone about the nerf last month" },
	{ "簡単に言うと、赤い範囲から離れていれば大丈夫です", "to put it simply, just stay out of the red circles" },
	{ "念願のクリアでした、待った甲斐がありました！", "that clear was a long time coming, totally worth the wait!" },
	{ "やっと戦闘状態が解けないバグを直してくれましたね！", "about damn time they fixed the stuck in combat bug!" },
	{ "少なくともリセット前にデイリーのイベントチケットを取って", "at the very least, grab your daily event tickets before reset" },
	{ "どうにもならなければ盾をセットして押し切りましょう", "if all else fails, we can just slot a shield and power through" },
	{ "ところで、ギルドトレーダーの入札は2時間後に締切です", "by the way, guild trader bids close in two hours" },
	{ "本サーバーに実装されるまで話半分に聞いておいてください", "take it with a grain of salt until it hits live" },
}

for _, c in ipairs(JA_CASES) do
	check(c[1], T.TranslateJaToEn(c[1]), c[2])
end

print(string.format("wave39_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
