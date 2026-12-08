-- Wave 44 evaluation suite (Cycles 426-435):
--  426. Nuanced contrast & focus ("It is not that <cl>, it is just that <cl>", "not only that", "as far as <NP> goes", "as far as I am concerned")
--  427. Idiomatic compulsion & phrasals ("cannot/could not help but <V>", "fall off", "switch back to", "get stuck in combat")
--  428. Frequency, perspective & summary idioms ("sooner or later", "more often than not", "for the most part", "in the long run", "from time to time", "on the other hand", "in other words", "to make a long story short", "truth be told")
--  435. Ja -> En outgoing chat (Wave 40)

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
	-- Cycle 426: Nuanced contrast & focus
	{ "It is not that the fight is hard, it is just that the timing is tight", "戦いは難しいというわけではありません、ただタイミングはきついというだけです" },
	{ "Not only that, the boss also spawns extra adds during execute", "それだけでなく、ボスも処刑フェーズの間追加の雑魚を湧かせます" },
	{ "We need to clear tonight, even if it means staying up late", "今夜クリアする必要があります、たとえ夜更かしすることになるとしても" },
	{ "As far as tank sets go, Turning Tide is still top tier", "タンクセットに関して言えば、ターニングタイドはまだ最強クラスです" },
	{ "As far as I am concerned, one-bar builds are totally fine for vet dungeons", "私としては、ワンバービルドはベテランダンジョンのために完全に大丈夫です" },

	-- Cycle 427: Idiomatic compulsion & phrasals
	{ "I cannot help but laugh every time someone falls off the bridge", "誰かが橋から落ちるときはいつでも、思わず笑います" },
	{ "I could not help but smile when we cleared it", "それをクリアしたとき、思わず笑いました" },
	{ "Sooner or later, everyone gets stuck in combat in Cyrodiil", "遅かれ早かれ、みんなはシロディールで戦闘状態が解除されなくなります" },
	{ "From time to time, I switch back to my warden just for fun", "ときどき、ちょうど楽しみのためにワーデンに切り替えて戻します" },

	-- Cycle 428: Frequency, perspective & summary idioms
	{ "More often than not, the tank dies because the healer got stunned", "たいていの場合、ヒーラーがスタンさせられたので、タンクは死にます" },
	{ "For the most part, our group handles the mechanics really well", "おおむね、私たちのグループは本当にギミックを上手に扱います" },
	{ "On the other hand, heavy attack builds have amazing survivability", "一方で、重攻撃中心のビルドはすごい生存力を持っています" },
	{ "In other words, do not stand in front of the boss", "言い換えると、ボスの前に立たないでください" },
	{ "To make a long story short, we got the trifecta on our last pull", "長い話を短くすると、最後のプルでトリフェクタを手に入れました" },
	{ "Truth be told, I prefer four-man dungeons over twelve-man trials", "正直なところ、12人用試練より4人用ダンジョンの方が好きです" },
}

for _, c in ipairs(CASES) do
	check(c[1], T.Translate(c[1]), c[2])
end

-- Cycle 435: Ja -> En outgoing chat (Wave 40)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "難しいわけではないんです、ただタイミングがきついだけです", "it's not that the fight is hard, it's just that the timing is tight" },
	{ "それだけでなく、処刑フェーズで追加の雑魚も湧きます", "not only that, the boss also spawns extra adds during execute" },
	{ "夜更かしすることになっても今夜クリアする必要があります", "we need to clear tonight, even if it means staying up late" },
	{ "タンクセットに関して言えば、潮の変わり目が今でも最強です", "as far as tank sets go, Turning Tide is still top tier" },
	{ "私としては、ベテランダンジョンならワンバービルドで十分です", "as far as I'm concerned, one-bar builds are fine for vet dungeons" },
	{ "誰かが橋から落ちるたびに思わず笑ってしまいます", "I can't help but laugh every time someone falls off the bridge" },
	{ "遅かれ早かれシロディールではみんな戦闘状態が解けなくなります", "sooner or later, everyone gets stuck in combat in Cyrodiil" },
	{ "長い目で見ればポーションは自作する方がゴールドを節約できます", "in the long run, crafting your own potions saves a ton of gold" },
	{ "ときどき気分転換にワーデンに戻して遊んでいます", "from time to time, I switch back to my warden just for fun" },
	{ "長い話を短くすると、最後のプルでトリフェクタを取りました", "to make a long story short, we got the trifecta on our last pull" },
}

for _, c in ipairs(JA_CASES) do
	check(c[1], T.TranslateJaToEn(c[1]), c[2])
end

print(string.format("wave44_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
