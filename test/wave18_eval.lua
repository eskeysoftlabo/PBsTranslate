-- Wave 18 evaluation suite (Cycles 166-175):
--  166. Inanimate subjects & RPG verbs ("cost <person> <thing>", "scales off", "ten times easier", "restore <resource>", "stuck combat bug", "favorite" -> お気に入りの, "add on")
--  167. Complex prepositions ("aside from", "in exchange for", "at the expense of", "in favor of", "in return for", "with respect to", "equal split", "dps gain", "guild dues")
--  168. ESO Champion Points (blue/red/green tree, Wrathful Strikes, Deadly Aim, Thaumaturge, Biting Aura, Fighting Finesse, Backstabber, Master-at-Arms, Meticulous Disassembly, Plentiful Harvest, Treasure Hunter, Steed's Blessing, Liquid Efficiency, out of combat, flank)
--  169. Trial mechanic callouts ("blood fountain", "Sanguine Prison", "break out", "dome", "deluge wave", "lightning cone", "Sanity's Edge", "wamasu", "frost atro", "main boss", "stacks")
--  170. Limitation, exception & accidental idioms (number words 11-90 fixing "thirty"->"thirsty" typo bug, "final" -> 最終の, "I swear", "for the first time", "by accident", "for good", "in vain")
--  171-174. Colloquial shorthand & daily guild chat ("tbh", "ngl", "prolly", "fr", "gimme a sec", "idk why", "smh", "afaik", "Friday night", "nvm", "fyi", "another two hours", "Happy birthday", "Hope you have an awesome day")
--  175. Ja -> En outgoing chat (Wave 15)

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
	-- Cycle 166: Inanimate subjects & RPG verbs
	{ "This patch broke my favorite add-on again", "今回のパッチで、また私のお気に入りのアドオンを壊しました" },
	{ "The latest update fixed the stuck combat bug in Cyrodiil", "最新のアップデートはシロディールで戦闘状態が解けないバグを直しました" },
	{ "One mistake cost us the trifecta run!", "ミス×1が私たちからトリフェクタ狙いの攻略を奪いました！" },
	{ "That skill scales off your highest offensive stats", "そのスキルはあなたの一番高い攻撃ステータスを参照して威力が上がります" },
	{ "Good positioning makes this fight ten times easier", "いい位置取りはこの戦いを10倍簡単にします" },
	{ "That potion restores both health and stamina immediately", "すぐにそのポーションは両方体力とスタミナを回復します" },

	-- Cycle 167: Complex prepositions
	{ "In addition to gold mats, the raffle also includes a crown crate", "ゴールド素材に加えて、抽選会もクラウン箱を含みます" },
	{ "Apart from the last boss, this dungeon is super chill", "最終ボスを除いて、このダンジョンはとてものんびりです" },
	{ "Aside from a few lag spikes, the raid went really smoothly", "いくつかのラグスパイクを除いて、レイドは本当に順調に行きました" },
	{ "Everyone gets an equal split regardless of dps", "みんなはDPSに関係なく均等分配を手に入れます" },
	{ "I traded my motif in exchange for 20 tempering alloy", "鍛造用合金×20と引き換えにスタイルを交換しました" },
	{ "In terms of pure single target dps, Relequen is still king", "純粋な単体対象DPSの点で、レレクエンはまだ王です" },
	{ "Do not sacrifice survivability at the expense of a tiny dps gain", "小さいDPS上昇を犠牲にして生存力を犠牲にしないでください" },
	{ "He swapped his gear in favor of a more defensive setup", "彼はもっと防御の構成を優先して彼の装備を切り替えました" },
	{ "In return for the carry, I sent the group some gold mats", "キャリーのお返しに、グループにゴールド素材を送りました" },
	{ "With respect to guild dues, new members get their first week free", "ギルド会費に関して、彼らの最初の週新しいメンバーが無料になります" },

	-- Cycle 168: ESO Champion Points
	{ "Swap Fighting Finesse for Backstabber when you can flank the boss", "ボスを側面から攻撃できるとき、バックスタッバーのために戦闘の技巧を切り替えてください" },
	{ "Don't forget to slot Meticulous Disassembly before deconstructing gear!", "装備を分解する前に丁寧な解体をセットするのを忘れないでください！" },
	{ "Plentiful Harvest and Treasure Hunter are must-haves in the green tree", "豊かな収穫とトレジャーハンターは緑ツリーで必須級です" },
	{ "Steed's Blessing gives you 20% movement speed out of combat", "駿馬の祝福は非戦闘時にあなたに20%移動速度をあげます" },
	{ "Master-at-Arms is better than Deadly Aim for direct damage builds", "武器の達人は直接ダメージビルドのために必殺の狙いよりいいです" },

	-- Cycle 169: Trial mechanic callouts
	{ "Drop the blood fountain on the edge of the room", "部屋の端に血の泉を落としてください" },
	{ "Watch for Sanguine Prison on the healer, break them out immediately!", "ヒーラーで血の牢獄を警戒してください、すぐに彼らを救出してください！" },
	{ "Stack tightly on the dome for the deluge wave, healers drop barrier", "ドームで大洪水の波のために同じ位置に密集してください、ヒーラーが障壁を撃ちます" },
	{ "Carry the arcane knot to the mirror before the timer explodes!", "タイマーが爆発する前に、鏡にアルケインの結び目を運んでください！" },
	{ "Watch out for the wamasu AoE in Sanity's Edge!", "正気の境界でワマス範囲攻撃に気をつけてください！" },
	{ "Clear the frost atro first, then focus the main boss", "先に氷の精霊をクリアしてください、それから、メインのボスに集中してください" },

	-- Cycle 170: Limitation, exception & accidental idioms
	{ "I swear I didn't stand in the fire on purpose!", "本当に誓いますが、火にわざと立ちませんでした！" },
	{ "I cleared vMA for the first time today without a guide!", "今日ガイドなしでvMAを初めてクリアしました！" },
	{ "At last, the final lead for Oakensoul dropped!", "ついに、オーケンソウル用の最終の手がかりはドロップしました！" },
	{ "The boss targets a random player every thirty seconds", "30秒ごとにボスはランダムなプレイヤーを狙います" },

	-- Cycles 171-174: Colloquial shorthand & daily guild chat
	{ "tbh I kinda wanna level a new warden this weekend", "正直に言うと、ちょっと今週末新しいワーデンをレベル上げしたいです" },
	{ "ngl that clear was prolly our cleanest run ever, fr!", "正直、そのクリアはたぶん今までで私たちの一番きれいな周回でした、マジで！" },
	{ "gimme a sec, my cat just jumped on my keyboard!", "ちょっと待ってください、私の猫はさっき私のキーボードにジャンプしました！" },
	{ "idk why my ping is so high tonight, smh", "今夜私のPingがなぜとても高いか分かりません、やれやれ" },
	{ "afaik the golden vendor resets on Friday night", "私の知る限り、黄金の商人は金曜日の夜リセットします" },
	{ "nvm I found the motif in my craft bag!", "やっぱりいいです、クラフトバッグでスタイルを見つけました！" },
	{ "Happy birthday! Hope you have an awesome day!", "誕生日おめでとう！素敵な一日になりますように！" },
	{ "Welcome back! How was your vacation?", "おかえりなさい！あなたの休暇はどうでしたか？" },
	{ "My dog is barking at the door, I'll be right back", "私の犬は扉で吠えています、すぐ戻ります" },
}

for _, c in ipairs(CASES) do
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
end

-- Cycle 175: Ja -> En outgoing chat (Wave 15)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "今回のパッチでお気に入りのアドオンが壊れました", "this patch broke my favorite add-on" },
	{ "キャリーのお返しにゴールド素材を送りました", "I sent you some gold mats in return for the carry" },
	{ "青ツリーに怒りの一撃と必殺の狙いをセットしています", "slotting wrathful strikes and deadly aim at blue tree" },
	{ "血の牢獄に入ったらすぐに救出してください！", "break them out of Sanguine Prison immediately" },
	{ "今日初めてvMAをクリアしました！", "cleared vMA today for the first time" },
	{ "メンテナンスがあと2時間延長されました", "maintenance got extended by another two hours" },
	{ "お誕生日おめでとうございます！素敵な一日になりますように！", "happy birthday, hope you have an awesome day" },
	{ "おかえりなさい！休暇はどうでしたか？", "welcome back, how was your vacation?" },
	{ "猫がキーボードに飛び乗りました", "my cat jumped on my keyboard" },
}

for _, c in ipairs(JA_CASES) do
	local got = T.TranslateJaToEn(c[1])
	check(c[1], got, c[2])
end

print(string.format("wave18_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
