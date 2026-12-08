-- Wave 17 evaluation suite (Cycles 156-165):
--  156. Modal + progressive / passive perfect ("could have been killed" double-passive fix, "standing still", "all weekend", "for at least an hour", degree "that hard")
--  157. Relative adverbs & non-restrictive which ("the reason why ... is that ...", "in which -> where", "which means/is why/was", "caster")
--  158. ESO status effects, major/minor buffs & skills ("Minor Brittle", "Major Evasion", "Off Balance", "Exploiter", "Chilled", "run Major Evasion")
--  159. Master writs, XP scrolls & style mats ("Psijic Ambrosia", "Mythic Aetherial Ambrosia", "crown mimic stone", "full motif book", "individual pages")
--  160. Advanced comparisons ("than expected", "not nearly as ... as" negation fix, "crafted set", "trial sets", "faster and faster", "the faster ..., the easier ...")
--  161-164. Colloquial reactions & tutorial instructions ("works for me", "that checks out", "you beat me to it", "make sure not to <V> before <cl>", "rather than <V-ing>", "save up", "step 1/2", "be careful not to", "try not to")
--  165. Ja -> En outgoing chat (Wave 14)

dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/engine.lua")
local T = LoadEngine()

local passed, failed = 0, 0
local function check(input, got, want)
	if got == want then
		passed = passed + 1
	else
		failed = failed + 1
		io.stderr:write(string.format("FAIL: %s\n  got:  %s\n  want: %s\n", input, tostring(got), tostring(want)))
	end
end

local CASES = {
	-- Cycle 156: Modal + progressive / passive perfect
	{ "He must be lagging hard right now, he is standing still in red", "今すぐ彼は一生懸命ラグっているに違いありません、彼は赤でじっと立っています" },
	{ "She might be running a different setup on her back bar", "彼女は彼女の裏バーに異なる構成を使っているかもしれません" },
	{ "We are supposed to be stacking on the left side during phase 2", "左側にフェーズ2の間固まっていることになっています" },
	{ "I will be farming vBRP all weekend if anyone wants to join", "もし誰かが参加したかったら、vBRPを週末ずっと周回しています" },
	{ "He could have been killed by the heavy attack if he hadn't blocked", "もし彼がブロックしていなかったら、彼は重攻撃に倒されたかもしれません" },
	{ "You shouldn't be standing behind the tank during a cleave", "タンクの後ろに範囲巻き込み攻撃の間立っているべきではありません" },
	{ "They must have been waiting in queue for at least an hour", "彼らはキューで少なくとも1時間待っていたに違いありません" },

	-- Cycle 157: Relative adverbs & non-restrictive which
	{ "The reason why we wiped is that nobody bashed the caster", "全滅した理由は誰も詠唱敵を妨害しなかったことです" },
	{ "That is the place where the secret boss spawns", "それは隠しボスが湧く場所です" },
	{ "The server went down again, which means we have to wait", "サーバーはまた落ちました、つまり待たなければなりません" },
	{ "He forgot to repair his armor, which is why he kept dying", "彼は彼の防具を修理するのを忘れました、だから彼は死に続けました" },
	{ "The dungeon in which that set drops is actually pretty easy", "そのセットがドロップするダンジョンは実はかなり簡単です" },
	{ "This is the guild where I met all my trial friends", "これは私がすべての試練友達に会ったギルドです" },

	-- Cycle 158: ESO status effects, major/minor buffs & skills
	{ "Make sure we have high uptime on Major Force and Minor Brittle", "威力(強)と脆弱(弱)で私たちが高い効果や攻撃を維持できる時間を持っているようにしてください" },
	{ "Our warden healer provides Minor Toughness and Major Courage", "私たちのワーデンヒーラーは頑強(弱)と勇気(強)を提供します" },
	{ "Keep Off Balance up on the boss for the Exploiter passive", "ボスで弱点突きパッシブのためにバランス崩しを維持してください" },
	{ "We need someone running an ice staff to proc Chilled and Minor Brittle", "冷気状態と脆弱(弱)を発動するために誰かに氷の杖を使うことが必要です" },
	{ "Always weave a light attack before Crystal Fragments procs", "水晶の断片が発動する前に、いつも軽攻撃を挟んでください" },
	{ "The tank is running Major Evasion to reduce AoE damage", "タンクは範囲ダメージを減らしに回避(強)を使っています" },

	-- Cycle 159: Master writs, XP scrolls & style mats
	{ "Does anyone have spare Psijic Ambrosia or Mythic Aetherial Ambrosia for sale?", "誰か販売のために予備のサイジックアンブロシアか神話エーテルアンブロシアを持っていますか？" },
	{ "I ran out of style materials, so I had to use a crown mimic stone", "スタイル素材を使い果たしました、だから、クラウンミミックストーンを使わなければなりませんでした" },
	{ "Can I buy a full motif book instead of individual pages?", "個別ページの代わりに完全なモチーフ本を買ってもいいですか？" },
	{ "Check the guild bank, there are plenty of provisioning writs in there", "ギルド銀行を確認してください、そこに十分な調理依頼があります" },

	-- Cycle 160: Advanced comparisons
	{ "Our clears are getting faster and faster every week", "毎週私たちのクリアはどんどん速くなっています" },
	{ "Veteran Cloudrest is not nearly as scary as people make it sound", "ベテランクラウドレストは全く人々がそれに音を作るほど怖くないです" },
	{ "The faster we burn the adds, the easier the heal check is", "私たちが雑魚を速く一気に削るほど、回復力チェックはもっと簡単です" },

	-- Cycles 161-164: Colloquial reactions & tutorial instructions
	{ "Sounds good to me, see you at 9!", "私には良さそうです、9時にまた会いましょう！" },
	{ "Works for me, I'll bring my healer", "私はそれで大丈夫です、ヒーラーを持ってきます" },
	{ "I'm down for a quick dungeon run!", "素早いダンジョン周回に乗り気です！" },
	{ "My pleasure, anytime!", "どういたしまして、いつでもどうぞ！" },
	{ "Good point, we should swap to two tanks for hard mode", "確かに、タンク2人にハードモードのために切り替えるべきです" },
	{ "Haha, you beat me to it!", "(笑)、先に言われてしまいました！" },
	{ "Step 1, clear the adds on the left. Step 2, stack on the boss.", "段階1、左で雑魚をクリアしてください。段階2、ボスに固まってください。" },
	{ "Be careful not to roll dodge off the edge of the platform!", "プラットフォームの端を離れてロール回避しないように気をつけてください！" },
	{ "Try not to stand in the red circles during the execute phase", "低体力時のとどめフェーズの間赤い範囲内に立たないようにしてください" },
	{ "Make sure not to pull the boss before everyone is ready", "みんなが準備できる前に、必ずボスを釣らないようにしてください" },
	{ "Rather than wasting gold on motifs, save up for gold mats", "スタイルでゴールドを無駄にするより、ゴールド素材のために貯めておいてください" },
}

for _, c in ipairs(CASES) do
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
end

-- Cycle 165: Ja -> En outgoing chat (Wave 14)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "私はそれで大丈夫です、ヒーラーを出します", "works for me, I'll bring my healer" },
	{ "今夜はパスします、明日早いので", "count me out tonight, I have to wake up early tomorrow" },
	{ "先に言われてしまいました！", "you beat me to it" },
	{ "なるほど筋が通っていますね", "that checks out" },
	{ "みんなが準備できる前にボスを釣らないでください", "make sure not to pull the boss before everyone is ready" },
	{ "威力(強)と脆弱(弱)の維持率を上げましょう", "let's keep high uptime on Major Force and Minor Brittle" },
	{ "ボスにバランス崩しを維持してください", "keep Off Balance up on the boss" },
	{ "予想よりずっと早くクリアできました！", "we cleared much sooner than expected" },
}

for _, c in ipairs(JA_CASES) do
	local got = T.TranslateJaToEn(c[1])
	check(c[1], got, c[2])
end

print(string.format("wave17_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
