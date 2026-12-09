-- PB's Translate -- Wave 8 (Cycles 66-75) Regression Suite (v1.6.0-dev)
--
-- Locks in structural improvements across Cycles 66-75:
--  66. Conditionals & concessions ("despite/in spite of <V-ing>", "supposing/assuming <cl>", "do <dps>", "pass <crown>", "undergeared")
--  67. Causative, perception & SVO+to-infinitive ("force/allow/enable/expect/encourage/convince/cause/require <O> to <V>", "charge at", "on day one", intransitive "turn/break", "<N>%")
--  68. Discourse & contrast connectors (fix double-demotion of mid-sentence x+v phrases in Grammar.lua, "whereas", "for the sake of", "contrary to popular belief", "disband", "side bosses")
--  69. ESO classes, skills & builds (fix 3rd-person "lets" vs "let's" in Syntax.lua, "build <crux>", "hit like a truck", "wall of elements", "oakensorc", "zenkosh", "stalking blastbones", "jabs", "parses")
--  70. Quantities, ranges & frequencies ("over/under/close to <N>", "<N> million", "every single", "in a row", "back to back", "per hour/second", "ticks", "out of <N>")
--  71. Polite requests & everyday conversation ("would/do you mind <V-ing>?", "I am afraid [that] <cl>", "make it to <event>", "see you at <time>", "do not mean to <V>", "rush <person>", "sorry to bother you", "take all the time you need")
--  72. ESO crafting, antiquities, companions & IA ("max out", "platinum dust", "excavating", "antiquity codex", "rapport", "Sharp-as-Night", "verses and visions", transitive "spawn" enemy-only guard)
--  73. MMO slang & idioms (block "still" as adjective before nouns, "what is <adj>" nominal clause, "perfected", "qol", "survivability", "into the ground", "stand in stupid", "move out of the red", "praise RNGesus")
--  74. Tag, negative & indirect questions ("any idea <wh/if>?", "how much <NP> goes for", "come back up", "so much", "left/right side")
--  75. Ja->En Wave 5 ("タンクできます", "初見です", "ギミックを教えていただけますか", "ここをスキップしますか", "ボスに集中してください", "すぐ蘇生します", "招待ありがとうございます", "今すぐ向かいます")

dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/engine.lua")
local T = LoadEngine()

local passed, failed = 0, 0
local function check(label, got, want)
	if got == want then
		passed = passed + 1
	else
		failed = failed + 1
		print(string.format("FAIL %-60s\n  got = %s\n  want= %s", label, tostring(got), tostring(want)))
	end
end

local CASES = {
	-- Cycle 66
	{ "in spite of losing a dps, we finished the trial", "DPSを失くすにもかかわらず、試練を終わらせました" },
	{ "despite being undergeared, he did great dps", "装備不足にもかかわらず、彼はすごいDPSを出しました" },
	{ "in case I crash again, pass crown to the healer", "私がまた落ちる場合に備えて、ヒーラーにクラウンを渡してください" },
	{ "supposing we skip hard mode, how long will it take?", "私たちがハードモードを飛ばすと仮定すると、どのくらいかかりますか？" },

	-- Cycle 67
	{ "I saw the boss charge at our healer", "ボスが私たちのヒーラーに突進するのを見ました" },
	{ "that mechanic forces everyone to stack on crown", "そのギミックはみんなにグループリーダーに集合することを強制します" },
	{ "this set allows you to sustain without heavy attacks", "このセットはあなたが重攻撃なしで維持することができるようにします" },
	{ "nobody expects you to know every mechanic on day one", "誰もあなたがすべてのギミックを初日に知っていることを期待しません" },
	{ "our raid lead encouraged us to try hard mode", "私たちのレイドリーダーは私たちにハードモードを試すように勧めました" },
	{ "we convinced him to join our progression group", "彼に私たちの攻略練習グループに参加するように説得しました" },
	{ "the patch caused my addons to break", "パッチは私のアドオンが壊れる原因になりました" },
	{ "I noticed the boss turning towards the group", "グループの方へ向いているボスに気づきました" },
	{ "we watched him solo the last 5% of the boss", "彼がボスの最後の5%をソロでやるのを見ました" },
	{ "this addon enables you to translate chat automatically", "このアドオンはあなたがチャットを自動的に翻訳することができるようにします" },

	-- Cycle 68
	{ "as a result, we had to disband the group", "その結果、グループを解散しなければなりませんでした" },
	{ "this set is great for AoE, whereas Relequen is better for single target", "このセットは範囲攻撃に向いています、一方で、レレクエンは単体対象にもっと良いです" },
	{ "instead of stacking, we should spread out here", "固まることの代わりに、ここで散るべきです" },
	{ "for the sake of time, let us skip the side bosses", "時間のために、サイドボスを飛ばしましょう" },
	{ "contrary to popular belief, this dungeon is actually easy", "一般的な考えとは逆に、このダンジョンは実は簡単です" },

	-- Cycle 69
	{ "always build 3 crux before casting fatecarver", "いつもフェイトカーバーを唱える前にクラックス×3を溜めてください" },
	{ "my magcro parses higher with stalking blastbones", "私のマジカネクロマンサーは高くストーキング・ブラストボーンと火力を計測します" },
	{ "Templar jabs feel so smooth after the update", "テンプラージャブはアップデートの後で滑らかです" },
	{ "are you running an oakensorc heavy attack build?", "オーケンソサ重攻撃中心のビルドを使っていますか？" },
	{ "magdk whip hits like a truck in execute", "マジカドラゴンナイトムチは処刑フェーズですさまじいダメージを与えます" },
	{ "do we have a zenkosh dk for this trial?", "この試練のためにゼンコシュドラゴンナイトを持っていますか？" },
	{ "make sure to keep wall of elements on your back bar", "必ず裏バーで属性の壁を維持してください" },
	{ "subclassing lets you mix skill lines from different classes", "サブクラスは異なるクラスからあなたにスキルラインを混ぜさせます" },

	-- Cycle 70
	{ "the boss has over 50 million hp", "ボスは5000万以上のHPを持っています" },
	{ "we cleared it in under 20 minutes", "20分未満でそれをクリアしました" },
	{ "we wiped three times in a row on the last boss", "最終ボスで3回連続で全滅しました" },
	{ "we cleared two dungeons back to back", "ダンジョン×2を連続でクリアしました" },
	{ "you can farm about 100k gold per hour here", "ここで約100kゴールドを1時間あたり周回できます" },
	{ "that skill ticks once per second", "そのスキルは1秒に1回発動します" },
	{ "out of 10 runs, I only got one inferno staff", "10周のうち、私は業火の杖×1だけを手に入れました" },
	{ "it took me close to 3 hours to get this lead", "この手がかりを手に入れるのに3時間近くかかりました" },

	-- Cycle 71
	{ "would you mind crafting a set of Julianos for me?", "私用のジュリアノスのセットをクラフトしてもらえますか？" },
	{ "would you mind waiting two minutes?", "2分間待ってもらえますか？" },
	{ "sorry to bother you, can you teleport to me?", "お邪魔してすみません、私のところにテレポートしてもらえますか？" },
	{ "no need to rush, take all the time you need", "急がなくてもいいです、必要なだけ時間をかけてください" },
	{ "I am afraid I cannot make it to raid tonight", "申し訳ありませんが、今夜レイドに参加できません" },
	{ "sounds like a plan, see you at 9", "いいですね、そうしましょう、9時にまた会いましょう" },
	{ "I do not mean to rush you, but we are starting soon", "私はあなたを急がせるつもりはありません、私たちはもうすぐ始まります" },

	-- Cycle 72
	{ "jewelry crafting surveys drop tons of platinum dust", "宝飾調査報告はたくさんのプラチナの塵を落とします" },
	{ "I just maxed out scrying and excavating on my main", "ちょうど私のメインので占術と発掘を最大まで上げました" },
	{ "how do I increase rapport with Sharp-as-Night quickly?", "シャープ・アズ・ナイトでどうやって親密度を速く増やしますか？" },
	{ "which verses and visions are best for Arc 4 in Infinite Archive?", "どの詩節とビジョンが無限のアーカイブでアーク4に一番向いていますか？" },

	-- Cycle 73
	{ "praise RNGesus, I finally got the perfected inferno staff!", "運の神様ありがとう、ついにパーフェクト業火の杖を手に入れました！" },
	{ "this game is not p2w at all, mostly cosmetics and qol", "このゲームは全く課金ゲーではありません、たいてい、見た目アイテムと利便性改善" },
	{ "they nerfed that skill into the ground", "彼らはそのスキルを徹底的に弱体化しました" },
	{ "I am not a meta slave, I just play what is fun", "環境装備信者ではありません、ちょうど楽しいものを遊びます" },
	{ "this build is a total glass cannon, zero survivability", "このビルドは完全な紙装甲の火力職です、ゼロ生存力" },
	{ "stop standing in stupid, move out of the red!", "敵の範囲攻撃の中に立たないでください、赤い範囲から出てください！" },

	-- Cycle 74
	{ "this trial is pretty fun, isn't it?", "この試練はかなり楽しいです、ですよね？" },
	{ "aren't you supposed to be on the left side?", "左側にいるはずではありませんか？" },
	{ "do you happen to know where the undaunted enclave is?", "もしかしてアンドーンテッドの居留地がどこにあるか知っていますか？" },
	{ "any idea when the server comes back up?", "サーバーがいつ復旧するか知っていますか？" },
	{ "any idea how much perfect roe goes for?", "完璧な魚卵がいくら取引されるか知っていますか？" },
	{ "how come my dps dropped so much after the patch?", "どうして私のDPSはパッチの後ですごく下がりましたか？" },
	{ "what makes this set better than Relequen?", "何がこのセットをレレクエンよりよくしますか？" },
}

for _, c in ipairs(CASES) do
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
end

-- Cycle 75: Ja -> En outgoing chat (Wave 5)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "タンクできます", "I can tank" },
	{ "ヒーラーできます", "I can heal" },
	{ "DPSできます", "I can dps" },
	{ "初見です、よろしくお願いします", "first time here, hi, nice to meet you" },
	{ "ギミックを教えていただけますか？", "could you explain the mechs?" },
	{ "ここをスキップしますか？", "are we skipping this?" },
	{ "ハードモードに挑戦しますか？", "are we trying HM?" },
	{ "食事が切れました", "food ran out" },
	{ "雑魚を先に倒しましょう", "let's kill adds first" },
	{ "ボスに集中してください", "focus on boss" },
	{ "すぐ蘇生します", "rezzing now" },
	{ "招待ありがとうございます", "thanks for the invite" },
	{ "今すぐ向かいます", "omw right now" },
}

for _, c in ipairs(JA_CASES) do
	local got = T.TranslateJaToEn(c[1])
	check(c[1], got, c[2])
end

print(string.format("wave8_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
