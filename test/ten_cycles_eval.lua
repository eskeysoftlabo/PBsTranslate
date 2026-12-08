-- PB's Translate -- 10-Cycle Iterative Refinement Regression Suite (v1.6.0-dev)
--
-- Locks in representative cases across all 10 refinement cycles:
--   1. Dungeon / Trial tactical & mechanic calls
--   2. Guild chat, emotions, reactions & conversational idioms
--   3. Trade, crafting, dual pricing, armor/weapon traits & ESO sets
--   4. Cyrodiil / Imperial City / Battlegrounds PvP calls
--   5. Complex Grammar 1 (be supposed to, used to, modal perfects, passives)
--   6. Complex Grammar 2 (compound subordinators, as..as possible, so..that, indirect wh)
--   7. Phrasal verbs & idioms (separable verbs, make sure to, turn out to be, in case)
--   8. Ultra-telegraphic chat & shorthand (sec, afk reasons, any1, wc, wait 1m)
--   9. ESO builds, gear, systems & beginner Q&A (inanimate need-to, around/about nums)
--  10. Hard typos, elongations, item links & user dictionary override priority

dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/engine.lua")
local T = LoadEngine()

local passed, failed = 0, 0
local function check(label, got, want)
	if got == want then
		passed = passed + 1
	else
		failed = failed + 1
		print(string.format("FAIL %-46s\n  got = %s\n  want= %s", label, tostring(got), tostring(want)))
	end
end

local function checkHas(label, got, needle)
	if type(got) == "string" and got:find(needle, 1, true) then
		passed = passed + 1
	else
		failed = failed + 1
		print(string.format("FAIL %-46s\n  got = %s\n  need= %s", label, tostring(got), tostring(needle)))
	end
end

local CASES = {
	-- Cycle 1: Dungeon / Trial tactical calls
	{ "normal", "tank, taunt the big add", "タンク、大きい雑魚を挑発してください" },
	{ "normal", "healer on left side, tank on right", "左側にヒーラー、右にタンク" },
	{ "normal", "go downstairs when the portal opens", "ポータルが開くとき、階下へ行ってください" },
	{ "normal", "get behind the pillar!", "柱の後ろに隠れてください！" },

	-- Cycle 2: Guild chat, emotions & reactions
	{ "normal", "omg that was hilarious!", "なんてこった、それはめちゃくちゃ面白かったです！" },
	{ "normal", "sorry to hear that", "それはお気の毒に" },
	{ "normal", "hope you feel better soon!", "早く良くなるといいですね！" },
	{ "normal", "take it easy, see you tomorrow", "気楽にしてね、また明日" },
	{ "normal", "welcome back! missed you", "おかえりなさい！会えなくて寂しかったです" },
	{ "normal", "thanks a ton, you are a lifesaver", "本当にありがとう、命の恩人です" },
	{ "normal", "no big deal, happy to help", "大したことないよ、喜んで手伝います" },
	{ "normal", "that caught me off guard", "それで不意を突かれました" },
	{ "normal", "I totally spaced out, sorry", "完全にぼーっとしました、ごめんなさい" },
	{ "normal", "what a close fight!", "なんて接戦でしょう！" },
	{ "normal", "I am down for that", "それに乗り気です" },
	{ "normal", "mind if I tag along?", "ついて行ってもいいですか？" },
	{ "normal", "it took me forever to farm this", "これを周回するのに長い時間がかかりました" },
	{ "normal", "not going to lie, I am exhausted", "正直に言うと、疲れ切っています" },

	-- Cycle 3: Trade, crafting, traits & ESO sets
	{ "normal", "WTS 200x Dreugh Wax 30k ea or 5.5m for all", "200個のドレウグのワックスを1個30kまたは合計5.5mで売ります" },
	{ "normal", "WTB 400 ancestor silk 15k per stack", "400個の先祖のシルクを1スタック15kで買います" },
	{ "normal", "WTS Mother Sorrow Inferno Staff purple divines 80k", "母の悲しみ業火の杖紫神々を80kで売りたいです" },
	{ "normal", "WTB Deadly Strike dagger gold nirnhoned PMO", "致命的な一撃ダガーゴールドニルンホーンを買いたいです、希望価格をささやいてください" },
	{ "normal", "how much for a stack of columbine?", "コロンバイン1スタックはいくらですか？" },
	{ "normal", "sorry, sold already", "ごめんなさい、もう売り切れました" },
	{ "normal", "best I can do is 100k", "出せる上限は100kです" },
	{ "normal", "meet me at Vivec City bank", "ヴィベク・シティの銀行で会いましょう" },
	{ "normal", "I will cod it to you right now", "今すぐ代金引換で送ります" },
	{ "normal", "where is the outfit station in Mournhold?", "外見変更台はモーンホールドでどこにありますか？" },
	{ "normal", "this motif goes for about 200k on trader", "このスタイルはトレーダーで約200kで取引されます" },
	{ "normal", "no lowballers please", "極端な値下げ交渉はご遠慮ください" },

	-- Cycle 4: Cyrodiil / Imperial City / Battlegrounds PvP calls
	{ "cyro", "oil the front door!", "正門に燃え盛る油を落としてください！" },
	{ "cyro", "flag is ticking, stay on point", "旗は占領進行中です、ポイントにいてください" },
	{ "cyro", "scroll run heading to faregyl", "星霜の書運搬がフェアユール砦に向かっています" },
	{ "cyro", "put down meatbags on the choke", "狭い通路で肉袋を置いてください" },
	{ "cyro", "camp up south of bleakers", "侵入者の基地の南に前線キャンプが建っています" },
	{ "cyro", "who has crown?", "誰がグループリーダーですか？" },
	{ "cyro", "stack on crown and push through", "グループリーダーに集合、押し切ってください" },
	{ "cyro", "ep took our home keep", "エボンハート・パクトは私たちの本拠地砦を取りました" },
	{ "cyro", "watch out for tel var gankers", "テルヴァー狙いのガンカーに気をつけてください" },
	{ "cyro", "focus the healer first in bg", "先にバトルグラウンドでヒーラーを集中攻撃してください" },

	-- Cycle 5: Complex Grammar 1
	{ "normal", "we could have cleared if the tank stayed alive", "もしタンクが生き残ったら、クリアできたかもしれません" },
	{ "normal", "I got kicked from the group for no reason", "グループから理由もなくキックされました" },
	{ "normal", "this set was nerfed last patch", "このセットは前回のパッチで弱体化されました" },
	{ "normal", "we were supposed to stack on the left", "左に固まるはずでした" },
	{ "normal", "you are supposed to interrupt that cast", "その詠唱を妨害することになっています" },
	{ "normal", "I am not supposed to be here", "ここにいるはずではありません" },
	{ "normal", "I used to play healer a lot", "以前はヒーラーをたくさん遊びました" },
	{ "normal", "this dungeon used to be much harder", "以前はこのダンジョンはずっともっと難しかったです" },
	{ "normal", "she had never done a vet trial before", "以前彼女はベテラン試練をしたことがありません" },

	-- Cycle 6: Complex Grammar 2
	{ "normal", "not sure how to fix this bug", "このバグの直し方を分かりません" },
	{ "normal", "I have no idea what happened", "何を起こったか分かりません" },
	{ "normal", "the room is so dark I cannot see the floor", "部屋がとても暗いので、床を見られません" },
	{ "normal", "he was so fast that nobody caught him", "彼がとても速かったので、誰も彼を捕まえませんでした" },
	{ "normal", "come as fast as possible!", "できるだけ速く来てください！" },
	{ "normal", "it is the same as before", "それは前と同じです" },
	{ "normal", "whether we win or lose, it was fun", "勝っても負けても、それは楽しかったです" },
	{ "normal", "even if we wipe, we can try again", "たとえ私たちが全滅するとしても、また試せます" },
	{ "normal", "even though I blocked, I still died", "私がブロックしたのに、まだ死にました" },
	{ "normal", "as long as the tank holds aggro, we are fine", "タンクがヘイトを引きつける限り、私たちは大丈夫です" },

	-- Cycle 7: Phrasal verbs & idioms
	{ "normal", "I need to log back in, my game froze", "ログインし直す必要があります、ゲームがフリーズしました" },
	{ "normal", "we are running out of time!", "時間がなくなっています！" },
	{ "normal", "keep an eye on the healer", "ヒーラーを注視してください" },
	{ "normal", "I cannot put up with this lag anymore", "このラグをもう我慢できません" },
	{ "normal", "it turned out to be really easy", "それは結局本当に簡単でした" },
	{ "normal", "did we make it in time?", "間に合いましたか？" },
	{ "normal", "I ran into a bug in the dungeon", "ダンジョンのバグに出くわしました" },
	{ "normal", "we should wrap this up soon", "すぐにこれを切り上げるべきです" },
	{ "normal", "he showed up right before the pull", "彼はプルの直前に来ました" },
	{ "normal", "we pulled it off on the last try!", "それを最後の挑戦でやり遂げました！" },
	{ "normal", "can you fill in for our tank?", "私たちのタンクの代わりを務めてもらえますか？" },
	{ "normal", "let us call it a night", "今日はここまでにしましょう" },
	{ "normal", "to be honest, I have no clue", "正直に言うと、まったく分かりません" },
	{ "normal", "in case anyone needs a port, whisper me", "誰かがテレポートが必要な場合に備えて、ささやいてください" },
	{ "normal", "make sure to repair your gear before we start", "私たちが始める前に、必ず装備を修理してください" },

	-- Cycle 8: Ultra-telegraphic chat & shorthand
	{ "normal", "u on?", "オンラインですか？" },
	{ "normal", "still up?", "まだ起きていますか？" },
	{ "normal", "omw sec", "向かっています、ちょっと待って" },
	{ "normal", "sry afk phone", "ごめんなさい、電話のため離席します" },
	{ "normal", "ty for inv", "招待ありがとう" },
	{ "normal", "g2g work tmrw", "もう行かないと、明日仕事があります" },
	{ "normal", "load screen forever", "ロード画面がずっと終わりません" },
	{ "normal", "any1 got food?", "誰かが料理を持っていますか？" },
	{ "normal", "relogging 1 sec", "ログインし直しています、ちょっと待って" },
	{ "normal", "sec grabbing food", "ちょっと待って、料理を取ってきています" },
	{ "normal", "wait 1m repair", "1分待ってください、修理してください" },
	{ "normal", "mb wrong chat", "ごめん、チャットを間違えました" },
	{ "normal", "wc", "チャットを間違えました" },
	{ "normal", "cya tmrw night", "またね、明日の夜" },

	-- Cycle 9: ESO builds, gear, systems & beginner Q&A
	{ "normal", "what cp do I need for vet trials?", "ベテラン試練のためにどんなCPが必要ですか？" },
	{ "normal", "how do you link an item in chat?", "どうやってチャットのアイテムをリンクしますか？" },
	{ "normal", "can I solo normal dungeons?", "ノーマルダンジョンをソロでやってもいいですか？" },
	{ "normal", "do I need eso plus to play this dlc?", "このDLCを遊ぶためにESO Plusが必要ですか？" },
	{ "normal", "is heavy attack build viable in vet content?", "重攻撃中心のビルドはベテランコンテンツで実用的ですか？" },
	{ "normal", "my dps is around 70k on trial dummy", "私のDPSは試練用の火力測定ダミーで約70kです" },
	{ "normal", "where is the undaunted enclave in Wayrest?", "アンドーンテッドの居留地はウェイレストでどこにありますか？" },
	{ "normal", "can someone explain how sticker book works?", "誰か、ステッカーブックがどうやって機能するか説明してもらえますか？" },
	{ "normal", "how do I reconstruct a set piece?", "どうやってセット装備を再構築しますか？" },
	{ "normal", "how do I queue for random normal dungeon?", "ランダムノーマルダンジョンのためにどうやってキューに入りますか？" },
	{ "normal", "what are daily crafting writs?", "デイリークラフト依頼は何ですか？" },

	-- Cycle 10: Hard typos, elongations, item links & multi-clause stress
	{ "normal", "WAITTTTTT dont pull yetttttt", "待って、まだ引かないでください" },
	{ "normal", "plsssss rez the healerrrr", "ヒーラーを蘇生してください" },
	{ "normal", "we neeed 1 more dpd for vet dugeon", "ベテランダンジョンのためにあと1人のDPSが必要です" },
	{ "normal", "can someoen shrae the dalies?", "誰か、デイリーを共有してもらえますか？" },
	{ "normal", "wts 10 |H1:item:54173:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0|h|h 25k ea PMO",
	  "10個の|H1:item:54173:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0|h|hを1個25kで売ります、希望価格をささやいてください" },
	{ "normal", "pc on |H1:item:54173:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0|h|h pls",
	  "|H1:item:54173:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0|h|hの相場を教えてください" },
	{ "normal", "as long as everyone interrupts the healer add, this fight is super easy",
	  "みんなが回復雑魚を妨害する限り、この戦いはとても簡単です" },
	{ "normal", "I have no idea where the quest giver is, can someone share the quest?",
	  "クエストNPCがどこにいるか分かりません、誰か、クエストを共有してもらえますか？" },
	{ "normal", "we were supposed to stack on the tank, but everyone ran away when the aoe spawned",
	  "私たちはタンクに固まるはずでした、範囲攻撃が湧いたとき、みんなは逃げました" },
	{ "normal", "wtb 5 perfect roe 35k ea, wts 20 kuta 3k ea pmo",
	  "5個の完璧な魚卵を1個35kで買います、20個のクタを1個3kで売ります、希望価格をささやいてください" },
	{ "normal", "g2g work tmrw, gg wp all, catch you tomorrow!",
	  "もう行かないと、明日仕事があります、お疲れさまでした、ナイスプレイ、皆さん、また明日！" },
}

for _, c in ipairs(CASES) do
	T.SetCyrodiilPriority(c[1] == "cyro")
	local got = T.Translate(c[2])
	check(c[2], got, c[3])
end

-- User dictionary override authority check
T.SetCyrodiilPriority(false)
T.SetUserEntries({ wc = "x:カスタムトイレ", divines = "n:カスタム神々" })
check("user override wc", T.Translate("wc"), "カスタムトイレ")
checkHas("user override divines", T.Translate("WTS Mother Sorrow Inferno Staff purple divines 80k"), "カスタム神々")
T.SetUserEntries({})

print(string.format("ten cycles eval: %d checks, %d failures", passed + failed, failed))
if failed > 0 then os.exit(1) end
