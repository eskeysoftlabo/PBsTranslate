-- Wave 21 evaluation suite (Cycles 196-205 — Crossing 200 Cycles!):
--  196. Subjunctive, wishes & counterfactual regret ("I wish I had <pp>" -> 〜たらよかったのに, "if only we had <pp>", "would rather <VP1> than <VP2>", "acts as if", "it is high time")
--  197. Reported speech & sentence-initial hedging adverbs ("Apparently ...", "Technically ...", "Realistically ...", "reset" verb alt, "get the timing right")
--  198. ESO Housing, Antiquities, Scrying & Excavating ("mythic pieces", "praxis", "blueprint", "purple diagram", "codex entries", "notable home", "visitor permissions")
--  199. ESO Guild Trading, Economy & Pricing ("TTC price", "COD me <item> at <price> each", "pricing items", "listing fee", "house cut", "buyout")
--  200. Complex time & idiomatic expressions ("past midnight", "on Monday morning", "at the end of the day", "it is all about <V-ing>", "in the long run", "from now on", "sooner or later", "was already over")
--  201-202. Raid Leading, Logs & Support Sets ("<ynq> so <cl>" -> ？そうすれば, "<be> in <gear>" -> を装備している, "Martial Knowledge", "Elemental Catalyst", "Nazaray", "raw DPS")
--  203-204. Cross-domain unseen stress test ("keep at it", "crown crates", "save <gold/time>", "already over")
--  205. Ja -> En outgoing chat (Wave 18)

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
	-- Cycle 196: Subjunctive, wishes & counterfactual regret
	{ "I wish I had farmed that lead during the event", "イベントの間私がその手がかりを集めたらよかったのに" },
	{ "If only we had saved our ults for the execute phase", "低体力時のとどめフェーズのために私たちがアルティメットを温存したらよかったのに" },
	{ "I would rather farm dungeons than sit in Cyrodiil queue", "シロディールのキューに座るよりダンジョンを周回する方がいいです" },
	{ "He acts as if he knows every mechanic in the trial", "まるで彼が試練ですべてのギミックを知っているかのように、彼は行動します" },
	{ "It is high time we cleared this hard mode", "そろそろ私たちがこのハードモードをクリアする頃です" },

	-- Cycle 197: Reported speech & sentence-initial hedging adverbs
	{ "The raid lead told me to hold block during the cone", "レイドリーダーは私に扇状攻撃の間防御し続けるように言いました" },
	{ "She asked me not to pull before everyone is ready", "みんなが準備できる前に、彼女は私に引かないようにお願いしました" },
	{ "Apparently the boss resets if you kite too far", "どうやら、もしあなたが遠すぎるを引き回したら、ボスはリセットします" },
	{ "Technically we can skip the trash pack on the left", "厳密には、左で雑魚集団を飛ばせます" },
	{ "Apparently the servers will be down for four hours tomorrow.", "どうやら、明日サーバーは4時間ダウンしています。" },

	-- Cycle 198: Housing, Antiquities, Scrying & Excavating
	{ "I am leveling scrying and excavating to get my mythic pieces", "神話アイテムの欠片を手に入れるために占術と発掘をレベル上げしています" },
	{ "Does anyone have a spare praxis or blueprint for sale?", "誰か販売のために予備の設計図(石工)か設計図(木工)を持っていますか？" },
	{ "Come check out my primary residence, I set visitor permissions", "私の本宅を来て確認してください、訪問者権限を設定します" },
	{ "Are you selling that purple diagram or formula?", "その紫の設計図か公式を売っていますか？" },
	{ "Come check out my new notable home whenever you have time.", "時間があるときはいつでも、私の新しい著名な家を来て確認してください。" },

	-- Cycle 199: Guild Trading, Economy & Pricing
	{ "Someone keeps undercutting my listings at the guild kiosk", "誰かがギルド露店で私の出品を安く出品し直し続けます" },
	{ "Can you COD me two stacks of columbine at 50k each?", "コロンバインのスタック×2を1つ50kで代金引換で送ってもらえますか？" },
	{ "WTS perfected motif, 300k obo, pm offer", "パーフェクトスタイルを売りたいです、300k、価格相談可、希望価格をささやいてください" },
	{ "Remember the listing fee and house cut when pricing items", "アイテムに値段をつけているとき、出品手数料と手数料を覚えています" },
	{ "Can I get a quick price check on this gold furnishing plan?", "このゴールド家具の設計図で素早い相場確認を手に入れてもいいですか？" },

	-- Cycle 200: Complex time & idiomatic expressions
	{ "By the time we finished the trial, it was past midnight", "私たちが試練を終わらせた頃には、それは真夜中過ぎでした" },
	{ "As far as I know, the patch drops on Monday morning", "私の知る限り、パッチは月曜日の朝に配信されます" },
	{ "I am in the middle of a dungeon, give me five minutes", "ダンジョンの最中です、5分ください" },
	{ "At the end of the day, it is all about having fun", "結局のところ、楽しみを持っていることがすべてです" },
	{ "From now on, let us stack behind the boss after every jump", "これからは、すべてのジャンプ後で、ボスの後ろで固まりましょう" },
	{ "Sooner or later that rare lead will finally drop", "遅かれ早かれ、そのレアな手がかりはついにドロップします" },
	{ "By the time I logged in, the guild event was already over.", "私がログインした頃には、ギルドイベントはもう終わっていました。" },

	-- Cycles 201-202: Raid Leading, Logs & Support Sets
	{ "Check your Combat Metrics to see your light attack weaving", "軽攻撃を挟む操作を見るためにCombat Metricsを確認してください" },
	{ "Can you upload the esologs so we can check buff uptimes?", "ESO Logsをアップロードしてもらえますか？そうすればバフ稼働率を確認できます？" },
	{ "Main tank is running Turning Tide and Pearlescent Ward", "メインタンクはターニングタイドとパールセントの守りを使っています" },
	{ "Off tank is in Saxhleel and Archdruid for major vulnerability", "サブタンクは脆弱(強)のためにサクスリールとアークドルイドを装備しています" },
	{ "Main tank is in Turning Tide and Nazaray for this boss.", "メインタンクはこのボスのためにターニングタイドとナザレイを装備しています。" },
	{ "We need someone on Martial Knowledge and Elemental Catalyst", "マーシャルナレッジとエレメンタルカタリストで誰かが必要です" },
	{ "Do not forget to use parse food on the trial dummy", "試練用の火力測定ダミーで火力用料理を使うのを忘れないでください" },

	-- Cycles 203-204: Stress test & polish
	{ "I wish I had bought more crown crates during the sale.", "販売の間私がもっとクラウン箱を買ったらよかったのに。" },
	{ "At the end of the day, mechanics matter more than raw DPS.", "結局のところ、ギミックは純粋なDPSよりもっと重要です。" },
	{ "Sooner or later you will get the trifecta title, keep at it!", "遅かれ早かれ、トリフェクタ称号を手に入れます、頑張って続けてください！" },
	{ "From now on, let us call out every interrupt in voice chat.", "これからは、ボイスチャットですべての妨害をコールしましょう。" },
	{ "It is high time they buffed nightblade healers again.", "そろそろ彼らがまたナイトブレードヒーラーを強化する頃です。" },
}

for _, c in ipairs(CASES) do
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
end

-- Cycle 205: Ja -> En outgoing chat (Wave 18)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "イベント中に集めておけばよかったです", "I wish I had farmed it during the event" },
	{ "そろそろクリアする頃です", "it's high time we cleared this" },
	{ "占術と発掘をレベル上げしています", "I'm leveling scrying and excavating" },
	{ "本宅を見に来てください", "come check out my primary residence" },
	{ "TTC相場を教えてもらえますか？", "can I get a TTC price check?" },
	{ "代金引換で送ってもらえますか？", "can you COD it to me?" },
	{ "結局のところ楽しむのが一番です", "at the end of the day, it's all about having fun" },
	{ "長い目で見ればお得です", "in the long run, it saves gold" },
	{ "これからはボスの後ろに集まりましょう", "from now on, let's stack behind the boss" },
	{ "遅かれ早かれドロップしますよ", "sooner or later it will drop" },
	{ "ダンジョンの最中です", "I'm in the middle of a dungeon" },
	{ "ESO Logsをアップロードしてもらえますか？", "can you upload the esologs?" },
	{ "メインタンクはターニングタイド装備です", "main tank is running Turning Tide" },
	{ "頑張って続けてください", "keep at it" },
}

for _, c in ipairs(JA_CASES) do
	local got = T.TranslateJaToEn(c[1])
	check(c[1], got, c[2])
end

print(string.format("wave21_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
