-- Wave 16 evaluation suite (Cycles 146-155):
--  146. Aspectual & phrasal flow ("is about to enrage", "get back to/into", "drop by", "pick up where we left off", "go ahead and <V>", "hold off on", "carry on", "a two year break")
--  147. Polite requests, offers & apologies ("would you be able to", "could you possibly", "I was wondering if", "excuse me for interrupting", "thank you in advance for", "no problem at all")
--  148. ESO mythics, monster sets & keys ("Velothi Ur-Mage's Amulet", "Harpooner's Wading Kilt", "Mora's Whispers", "Sea-Serpent's Coil", "Markyn Ring", "Death Dealer's Fete", "Gaze of Sithis", "Slimecraw", "Baron Zaudrus", "undaunted keys", "mystery coffers", "veteran difficulty")
--  149. Build stats, penetration, potions & food ("armor cap", "bi-stat food", "spell power pots", "heroism pots", "lack" verb, "Lava Foot Soup", "Ghastly Eye Bowl")
--  150-152. 150-Cycle milestone: reactions, discourse & advanced clauses ("around 9 pm EST", "every time", "in that case", "even so", "streak", "does that mean <cl>?", "the moment", "nevertheless")
--  153-154. Protection & userLexicon audit (URL protection https://..., @AccountID mentions, T.userLexicon precedence)
--  155. Ja -> En outgoing chat (Wave 13)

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
	-- Cycle 146: Aspectual & phrasal flow
	{ "The boss is about to enrage, burn it down now!", "ボスは発狂するところです、それを一気に倒してください、今！" },
	{ "Let's get back to farming once the server comes back up", "サーバーが復旧するとき、周回することに戻りましょう" },
	{ "Feel free to drop by my house anytime to use the dummy", "気軽に火力測定ダミーを使うために私の家に立ち寄ってください、いつでもどうぞ" },
	{ "Let's pick up where we left off tomorrow night", "明日の夜前回の続きから再開しましょう" },
	{ "Go ahead and pull whenever the tank is ready", "タンクが準備できるときはいつでも、そのまま引いてください" },
	{ "We should hold off on buying gold mats until the event starts", "イベントが始まるまで、ゴールド素材を買うことを見送るべきです" },
	{ "Carry on without me, my internet just died", "私なしで続けてください、私のインターネットはさっき死にました" },
	{ "She is finally getting back into ESO after a two year break", "彼女はついに2年の休憩の後でESOに復帰しています" },

	-- Cycle 147: Polite requests, offers & apologies
	{ "Would you be able to fill in as tank for our trial tonight?", "今夜タンクとして私たちの試練のために代わりに入ってもらえますか？" },
	{ "Could you possibly link your build after this run?", "この周回の後でビルドをもしかするとリンクしてもらえますか？" },
	{ "Do you happen to have any spare tempering alloy for sale?", "もしかして販売のために予備の鍛造用合金を持っていますか？" },
	{ "I was wondering if you could help me clear vMA", "vMAをクリアするのを手伝ってもらえますか" },
	{ "Excuse me for interrupting, where do I turn in this quest?", "割り込んで申し訳ありません、どこでこのクエストを報告しますか？" },
	{ "Thank you in advance for the invite!", "招待、あらかじめありがとうございます！" },
	{ "Would you like me to share the daily quest with the group?", "私にグループとデイリークエストを共有してほしいですか？" },

	-- Cycle 148: ESO mythics, monster sets & keys
	{ "I spent 20 undaunted keys on mystery coffers and still didn't get the medium shoulder!", "謎の保管箱でアンドーンテッドの鍵×20を使って、まだ中装の肩装備を手に入れませんでした！" },
	{ "The monster mask only drops on veteran difficulty", "モンスターマスクはベテラン難易度にドロップします" },
	{ "Velothi Ur-Mage's Amulet is best in slot for arcanist right now", "今すぐヴェロシのウア魔術師のアミュレットはアルカニストのために最強装備です" },
	{ "Should I run Harpooner's Wading Kilt or Mora's Whispers for parsing?", "ダミー相手の火力測定のために銛打ちのウェーディングキルトかモラの囁きを使うべきですか？" },
	{ "Sea-Serpent's Coil and Markyn Ring are super popular in PvP", "海蛇のコイルとマーキン指輪はPvPでとても人気です" },
	{ "Death Dealer's Fete gives huge max stats in long fights", "デスディーラーの祝宴は長い戦いで巨大な最大ステータスをあげます" },
	{ "Gaze of Sithis is still great for tanky PvP builds", "シシスの凝視はまだ硬いPvPビルドに向いています" },
	{ "Does the Golden Vendor have Zaan or Slimecraw mask this weekend?", "今週末黄金の商人はザーンかスライムクロウ仮面を持っていますか？" },
	{ "I finally got the Baron Zaudrus style page from vCA!", "ついにvCAからバロン・ザウドラススタイルページを手に入れました！" },

	-- Cycle 149: Build stats, penetration, potions & food
	{ "Tanks provide major breach and minor breach, so dps only need 7k penetration", "タンクが侵害(強)と侵害(弱)を提供します、だから、DPSは7k貫通だけが必要です" },
	{ "The Lover mundus is great for solo play when you lack penetration", "あなたが貫通が不足しているとき、恋人座のムンダスはソロプレイに向いています" },
	{ "How much crit chance do you have unbuffed?", "どれくらいのクリティカル率をバフなしで持っていますか？" },

	-- Cycles 150-152: 150-Cycle milestone: reactions, discourse & advanced clauses
	{ "Fair enough, I'll switch to healer so we don't wait in queue for ages", "なるほど、私はヒーラーに切り替えますので、私たちはキューですごく長い間待ちません" },
	{ "Same here, my ping always spikes around 9 pm EST", "私もです、午後9時(EST)ごろ私のPingはいつも急上昇します" },
	{ "The moment I ported into Cyrodiil, the server kicked me out", "私がシロディールの中にテレポートした瞬間、サーバーは私を外にキックしました" },
	{ "In that case, let's postpone tonight's run to Thursday", "それなら、木曜日に今夜の周回を延期しましょう" },
	{ "The raid was super chaotic; even so, we cleared with zero deaths!", "レイドはとても混沌としていました、それでも、デスなしでクリアしました！" },
	{ "Nevertheless, I think this new set is worth farming for hard mode", "それにもかかわらず、ハードモードのためにこの新しいセットが周回する価値があると思います" },
	{ "RIP my streak, I died at 1% on the last boss of vMA!", "ご愁傷様、私の連続記録、1%でvMAの最終ボスで死にました！" },
	{ "Wait, does that mean we don't need a second tank for this boss?", "待って、それはこのボスのために2番目のタンクが必要ではないということですか？" },

	-- Cycles 153-154: URL & @AccountID protection
	{ "@GuildLead_99 can you invite @NewPlayer-01 to the trial?", "@GuildLead_99、試練に@NewPlayer-01を招待してもらえますか？" },
	{ "Check the guide at https://eso-hub.com/en/sets before raid.", "https://eso-hub.com/en/setsでレイドの前にガイドを確認してください。" },
	{ "Join discord at https://discord.gg/eso-guild!", "https://discord.gg/eso-guildでDiscordに参加してください！" },
}

for _, c in ipairs(CASES) do
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
end

-- User lexicon precedence check
T.SetUserEntries({ ["trifecta"] = "三冠王" })
check("userLexicon override", T.Translate("we got the trifecta!"), "もらいました、三冠王！")
T.SetUserEntries({})

-- Cycle 155: Ja -> En outgoing chat (Wave 13)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "ボスがもうすぐ発狂します、一気に削ってください！", "the boss is about to enrage, burn it down now" },
	{ "前回の続きから再開しましょう", "let's pick up where we left off" },
	{ "割り込んで申し訳ありません", "excuse me for interrupting" },
	{ "あらかじめありがとうございます！", "thank you in advance" },
	{ "ヴェロシのアミュレットはアルカニスト最強装備です", "Velothi amulet is best in slot for arcanist" },
	{ "防御上限を超えています", "you are over the armor cap" },
	{ "次のパッチまで変性クリスタルは温存します", "saving my transmutes until the next patch" },
	{ "それなら木曜日に延期しましょう", "in that case let's postpone it to Thursday" },
	{ "つまりサブタンク不要ということですか？", "so does that mean we don't need an off tank?" },
	{ "初ベテラン試練のキャリーありがとうございました！", "thanks a ton for carrying me through my first vet trial" },
}

for _, c in ipairs(JA_CASES) do
	local got = T.TranslateJaToEn(c[1])
	check(c[1], got, c[2])
end

print(string.format("wave16_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
