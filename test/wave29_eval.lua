-- Wave 29 evaluation suite (Cycles 276-285):
--  276. Habitual past & change of state ("no longer drops" -> もうドロップしません, "still have not gotten")
--  277. Conditional & hypothetical ("what if we run three healers" -> 編成する, "if it were not for <NP>", "or else")
--  278. Scribing, Grimoires & Luminous Ink ("luminous ink", "banner bearer", "soul burst", "class mastery", "shield throw", "traveling knife", "skill style")
--  279. Raid Synergies, Buffs & Debuffs ("energy orb", "blood altar", "hit synergies" -> 使う, "combat prayer", "reviving barrier", "glacial colossus")
--  280. Coaching, tips & encouragement ("have you tried swapping", "just a heads up", "keep in mind that ...")
--  281-282. Trade, Mail & Item Binding ("check your mail", "inbox", "resend", "bind on equip", "going rate")
--  285. Ja -> En outgoing chat (Wave 26)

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
	-- Cycle 276: Habitual past & change of state
	{ "This boss no longer drops that style page", "このボスはもうそのスタイルページを落としません" },
	{ "I still have not gotten the lead from the final boss", "まだ最終ボスから手がかりを手に入れていません" },

	-- Cycle 277: Conditional & hypothetical
	{ "What if we run three healers for the hard mode progression?", "もし私たちがハードモード攻略練習のためにヒーラー3人を編成したらどうですか？" },
	{ "If it were not for that clutch barrier, we would have wiped", "その神がかった障壁がなかったら、全滅したでしょう" },

	-- Cycle 278: Scribing, Grimoires & Luminous Ink
	{ "Anyone farming luminous ink for scribing grimoires today?", "誰かが今日書記グリモアのためにルミナスインクを周回していますか？" },
	{ "Try running banner bearer and soul burst with class mastery", "クラスマスタリーでバナーベアラーとソウルバーストを使うことを試してください" },
	{ "Shield throw and traveling knife are awesome scribing skills", "シールドスローと旅するナイフはすごい書記スキルです" },
	{ "I just unlocked the purple skill style for wall of elements", "さっき属性の壁のために紫スキルスタイルを解除しました" },

	-- Cycle 279: Raid Synergies, Buffs & Debuffs
	{ "Make sure you hit the energy orb and blood altar synergies", "エネルギーオーブと血の祭壇シナジーを使うようにしてください" },
	{ "Healers keep combat prayer up and drop reviving barrier on execute", "ヒーラーが戦いの祈りを維持して、処刑フェーズに蘇生障壁を撃ってください" },
	{ "Drop glacial colossus right before the burn phase starts", "集中攻撃フェーズが始まる直前に、氷河のコロッサスを撃ってください" },

	-- Cycle 280: Coaching, tips & encouragement
	{ "Have you tried swapping to a lightning staff on your back bar?", "裏バーで稲妻の杖に切り替えることを試しましたか？" },
	{ "Just a heads up, the boss enrages after eight minutes", "念のためお知らせすると、ボスは8分の後で発狂します" },
	{ "Keep in mind that this dungeon has a secret boss behind the waterfall", "このダンジョンは滝の後ろで隠しボスを持っていることを覚えておいてください" },

	-- Cycles 281-282: Trade, Mail & Item Binding
	{ "Check your mail, I just sent the potions and food", "メールを確認してください、さっきポーションと料理を送りました" },
	{ "Sorry my inbox was full, can you resend that mail?", "ごめんなさい、私の受信箱はいっぱいでした、そのメールを再送してもらえますか？" },
	{ "Overland sets are bind on equip so you can sell them at guild traders", "フィールドセットは装備時に譲渡不可なので、ギルドトレーダーで彼らを売れます" },
	{ "What is the going rate for luminous ink right now?", "今すぐ現在の相場はルミナスインクのために何ですか？" },
}

for _, c in ipairs(CASES) do
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
end

-- Cycle 285: Ja -> En outgoing chat (Wave 26)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "その障壁がなかったら全滅していました", "if it weren't for that barrier, we would have wiped" },
	{ "ルミナスインクを集めています", "I'm farming luminous ink" },
	{ "エネルギーオーブと血の祭壇を使ってください", "hit the energy orb and blood altar synergies" },
	{ "戦いの祈りを維持してください", "keep combat prayer up" },
	{ "集中攻撃の前に氷河のコロッサスを撃ってください", "drop glacial colossus before the burn phase" },
	{ "裏バーを稲妻の杖に変えてみましたか？", "have you tried a lightning staff on back bar?" },
	{ "念のためお知らせすると8分で発狂します", "just a heads up, boss enrages at 8 mins" },
	{ "滝の後ろに隠しボスがいるのを覚えておいてください", "keep in mind there's a secret boss behind the waterfall" },
	{ "メールを確認してください、ポーションを送りました", "check your mail, I sent the potions" },
	{ "受信箱がいっぱいでした、再送してもらえますか？", "my inbox was full, can you resend?" },
	{ "ダンジョン装備は2時間取引可能です", "dungeon gear is tradeable for 2 hours" },
	{ "ルミナスインクの今の相場はいくらですか？", "what's the going rate for luminous ink?" },
	{ "惜しい、あと2パーセントでした", "so close, we almost had it at 2 percent" },
	{ "落胆しないでください、どんどん近づいています", "don't get discouraged, we are getting closer" },
}

for _, c in ipairs(JA_CASES) do
	local got = T.TranslateJaToEn(c[1])
	check(c[1], got, c[2])
end

print(string.format("wave29_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
