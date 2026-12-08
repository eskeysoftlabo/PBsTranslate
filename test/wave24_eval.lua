-- Wave 24 evaluation suite (Cycles 226-235):
--  226. Indirect questions & embedded wh-clauses ("wonder why", "tell me how long", "which set" noun norm)
--  227. MMO teamwork phrasal verbs ("group back up", "take turns <V-ing>" -> 交代で<V>, "power through", "last ten percent", "fell behind", "catch up")
--  228. Battlegrounds & Imperial City Sewers ("Chaosball", "Tel Var multiplier", "Arena District", "Memorial District", "sewer bosses", "Molag Bal")
--  229. Chapters, Zones & Guild Skill Lines ("West Weald zone story", "Gold Road", "Apocrypha", "Telvanni Peninsula", "skyshard locations", "Legerdemain")
--  230. Purpose, reason & contrast prepositions ("stack shields" -> 重ねる, "so as not to", "thanks to", "on behalf of", "thank you all for <V-ing>", "due to server lag")
--  231-232. Casual guild banter & IRL breaks ("quick bio break", "walked on my keyboard", "fat fingered my ult", "wrong chat", "sorry for the delay")
--  235. Ja -> En outgoing chat (Wave 21)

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
	-- Cycle 226: Indirect questions
	{ "I wonder why the boss skipped that phase", "ボスがなぜその段階を飛ばしたか気になります" },
	{ "Tell me how long the maintenance usually lasts", "メンテナンスが普段どのくらい続くか教えてください" },

	-- Cycle 227: MMO teamwork phrasal verbs
	{ "Take turns interrupting the boss so nobody runs out of stamina", "交代でボスを妨害しますので、誰もスタミナを使い果たしません" },
	{ "We can power through the last ten percent if everyone drops ult", "もしみんながアルティメットを撃ったら、残り10パーセントを力で押し切れます" },
	{ "Hold on, I fell behind on the bridge, wait for me to catch up", "ちょっと待って、橋で遅れをとりました、追いつくために私を待ってください" },

	-- Cycle 228: Battlegrounds & Imperial City Sewers
	{ "Queue popped for Chaosball, grab the ball and stay near the healer", "キューはカオスボールのためにマッチしました、ボールを掴んでください、ヒーラーの近くにいてください" },
	{ "Do not lose your Tel Var multiplier in the Imperial City sewers", "インペリアルシティ下水道でテルヴァー倍率を失くさないでください" },
	{ "Watch out, enemy gankers are camping the Arena District and Memorial District", "気をつけて、敵ガンカーはアリーナ地区と記念地区をキャンプしています" },
	{ "We are farming sewer bosses and Molag Bal in the center", "中央で下水道ボスとモラグ・バルを周回しています" },

	-- Cycle 229: Chapters, Zones & Guild Skill Lines
	{ "I am finishing the West Weald zone story in Gold Road", "ゴールドロードでウェストウィールドゾーンストーリーを終わらせています" },
	{ "Apocrypha and Telvanni Peninsula have awesome skyshard locations", "アポクリファとテルヴァンニ半島はすごいスカイシャードの場所を持っています" },
	{ "Do not forget Legerdemain and Thieves Guild passives for pickpocketing", "スリをすることでスリスキルと盗賊ギルドパッシブを忘れないでください" },

	-- Cycle 230: Purpose, reason & contrast prepositions
	{ "We stacked shields in order to survive the burst damage", "バーストダメージを生き残るために、盾を重ねました" },
	{ "Walk slowly so as not to pull the extra trash pack", "余分雑魚集団を引かないように、ゆっくり歩いてください" },
	{ "Thanks to our healer, nobody died during that execute phase", "私たちのヒーラーのおかげで、誰もその低体力時のとどめフェーズの間死にませんでした" },
	{ "On behalf of the guild, thank you all for joining the event!", "ギルドを代表して、皆さんイベントに参加してくれてありがとうございます！" },
	{ "Due to server lag, we decided to postpone the score push", "サーバーラグのせいで、スコアランを延期することにしました" },

	-- Cycles 231-232: Casual guild banter & IRL breaks
	{ "Quick bio break, I need to grab some water and walk my dog", "素早いトイレ休憩、水を取ってくる必要があります、私の犬を散歩させてください" },
	{ "Sorry my cat walked on my keyboard and pulled the boss", "ごめんなさい、私の猫は私のキーボードに歩いて、ボスを釣りました" },
	{ "Oops I fat fingered my ult on the trash pack, my bad", "おっと、雑魚集団でアルティメットを押し間違えました、私のミスです" },
	{ "Haha wrong chat, meant to send that in guild chat", "(笑)、チャットを間違えました、ギルドチャットにそれを送るつもりでした" },
	{ "Sorry for the delay, dinner is ready so I have to log off soon", "遅れてごめんなさい、夕ごはんは準備ができていますので、すぐにログアウトしなければなりません" },
}

for _, c in ipairs(CASES) do
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
end

-- Cycle 235: Ja -> En outgoing chat (Wave 21)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "交代でボスを妨害してください", "take turns interrupting the boss" },
	{ "残り10パーセントを押し切りましょう", "let's power through the last 10 percent" },
	{ "遅れをとりました、追いつくまで待ってください", "I fell behind, wait for me to catch up" },
	{ "カオスボールのキューがマッチしました", "queue popped for Chaosball" },
	{ "インペリアルシティの下水道で周回しています", "farming in the Imperial City sewers" },
	{ "ゴールドロードのストーリーを進めています", "working on the Gold Road story" },
	{ "ヒーラーのおかげで誰も死にませんでした", "thanks to our healer, nobody died" },
	{ "サーバーラグのせいで延期になりました", "postponed due to server lag" },
	{ "ちょっとトイレ休憩してきます", "quick bio break, brb" },
	{ "猫がキーボードの上を歩いてしまいました", "my cat walked on my keyboard" },
	{ "アルティメットを押し間違えました", "I fat fingered my ult" },
	{ "チャットを間違えました、すみません", "wrong chat, sorry" },
	{ "遅れてすみません、もうすぐ落ちます", "sorry for the delay, I have to log off soon" },
	{ "皆さんイベントに参加してくれてありがとうございます", "thank you all for joining the event!" },
}

for _, c in ipairs(JA_CASES) do
	local got = T.TranslateJaToEn(c[1])
	check(c[1], got, c[2])
end

print(string.format("wave24_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
