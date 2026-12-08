-- Wave 45 evaluation suite (Cycles 436-445 — 45-Wave / 450-Cycle Milestone!):
--  436. Everyday & console chat stress fixes ("almost out of soul gems", "you are all set", "do a quick ready check", "getting nerfed", "have a great rest of your weekend")
--  437. Everyday MMO reliability ("controller just died mid fight", "cat walked across my keyboard", "missed the invite", "skills are not firing", "luxury furnisher", "link the build guide")
--  438. Cyrodiil live stress audit ("man the oils", "forward camp behind the keep", "siege repair kit", "lfg smallscale or bomber group, x")
--  445. Ja -> En outgoing chat (Wave 41)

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

local PVE_CASES = {
	-- Cycle 436: Everyday & console chat stress fixes
	{ "I am almost out of soul gems, can someone spare ten?", "ほとんど魂石を切らしています、誰か、10のを割いてもらえますか？" },
	{ "You are all set, check your mail for the crafted gear", "準備完了です、クラフト装備のためにメールを確認してください" },
	{ "Can we do a quick ready check before pulling the final boss?", "最終ボスを釣る前に素早い準備確認をしてもいいですか？" },
	{ "That new mythic is busted in PvP, it is definitely getting nerfed", "その新しい神話アイテムはPvPで強すぎます、それは絶対に弱体化されます" },
	{ "Take care and have a great rest of your weekend!", "気をつけて、残りの週末を楽しんでください！" },

	-- Cycle 437: Everyday MMO reliability
	{ "Do you mind if I grab this heavy sack or does someone else need it?", "この重い袋を掴んでもいいですか、それとも他に誰か、それが必要ですか？" },
	{ "My controller just died mid fight, give me ten seconds!", "私のコントローラーはさっき戦闘中に切れました、10秒ください！" },
	{ "Hold on, my cat just walked across my keyboard haha", "ちょっと待って、私の猫はさっき私のキーボードの向こうに歩きました、(笑)" },
	{ "I have been farming this dungeon all day and still no dagger drop", "このダンジョンを一日中周回しています、まだダガードロップがありません" },
	{ "Sorry I missed the invite, I was in a loading screen", "ごめんなさい、招待を逃しました、ロード画面にいました" },
	{ "Anyone know where the luxury furnisher is this weekend?", "誰かが今週末高級家具商人がどこにいるか知っていますか？" },
	{ "Not sure why my skills are not firing, might be server lag", "私のスキルがなぜ発動していないか分かりません、サーバーラグかもしれません" },
	{ "Can someone link the build guide in Discord?", "誰か、Discordでビルドガイドをリンクしてもらえますか？" },
}

T.SetCyrodiilPriority(false)
for _, c in ipairs(PVE_CASES) do
	check(c[1], T.Translate(c[1]), c[2])
end

-- Cycle 438: Cyrodiil live stress audit
local CYRO_CASES = {
	{ "red zerg incoming from south gate, man the oils!", "南の門からパクトの大集団インカミング、油を使ってください！" },
	{ "we need a forward camp behind the keep right now", "今すぐ砦の後ろで前線キャンプが必要です" },
	{ "anyone got a spare siege repair kit? wall is at 15 percent", "誰かが予備の攻城修理キットを持っていますか？壁は15パーセントにあります" },
	{ "lfg smallscale or bomber group, x", "グループメンバーを探している、少人数戦かボマーグループ、グループを探しています" },
}

T.SetCyrodiilPriority(true)
for _, c in ipairs(CYRO_CASES) do
	check("[CYRO] " .. c[1], T.Translate(c[1]), c[2])
end
T.SetCyrodiilPriority(false)

-- Cycle 445: Ja -> En outgoing chat (Wave 41)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "魂石をほとんど切らしています、10個ほど分けてもらえますか", "I'm almost out of soul gems, can someone spare ten?" },
	{ "戦闘中にコントローラーの充電が切れました、10秒待って！", "my controller just died mid fight, give me ten seconds!" },
	{ "準備完了です、クラフト装備はメールを確認してください", "you're all set, check your mail for the crafted gear" },
	{ "最終ボスを釣る前に素早く準備確認をしてもいいですか", "can we do a quick ready check before pulling the final boss?" },
	{ "あの新しい神話アイテムはPvPで強すぎて絶対弱体化されます", "that new mythic is busted in PvP, it's definitely getting nerfed" },
	{ "皆さんお疲れさまでした、また来週の同じ時間に会いましょう", "gg everyone, see you all same time next week!" },
	{ "気をつけて、残りの週末を楽しんでくださいね！", "take care and have a great rest of your weekend!" },
	{ "南の門からパクトの大集団が来ています、油を使って！", "red zerg incoming from south gate, man the oils!" },
	{ "今すぐ砦の裏に前線キャンプが必要です", "we need a forward camp behind the keep right now" },
	{ "予備の攻城修理キットありますか？壁が15パーセントです", "anyone got a spare siege repair kit? wall is at 15 percent" },
}

for _, c in ipairs(JA_CASES) do
	check(c[1], T.TranslateJaToEn(c[1]), c[2])
end

print(string.format("wave45_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
