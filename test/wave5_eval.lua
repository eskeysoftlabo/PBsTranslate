-- PB's Translate -- Wave 5 (Cycles 39-45) Regression Suite (v1.6.0-dev)
--
-- Locks in structural improvements across Cycles 39-45:
--  39. Indirect/negative/else questions ("is back up", "how to do", "why don't we/you", "what/who/where else", "how many more", "which one of", "what kind of")
--  40. Quantities, ranges & frequencies ("at least/most", "fewer than", "<num> am/pm", "every 30 seconds", "every other day", "dozens of", inanimate "is left", "about N percent of")
--  41. Compound prepositions & discourse markers ("server maintenance", "other than", "on top of that", "in addition to", "in other words")
--  42. Adjective + preposition collocations ("short on", "capable of", "mad at", "jealous of", "call out", "great for", "thanks for being <adj>")
--  43. Advanced verb patterns & passives ("meant to", "tend/fail/pretend/happen to", "it turned out [that]", "immune to", "covered in", "locked behind", "fall apart", "take forever")
--  44. Deep ESO practical chat ("put up", indefinite contact relative "an armory assistant I can use", "best for", "as <NP>", "watch for", "push back", "congrats on <NP>", companions/golden vendor)
--  45. Ja->En outgoing chat improvements ("〜ていただけますか", "〜てきます", "変更しています", "受けました", "気をつけて", "よくわかりません", "次の", "回線が重いです", "落ちました", "come here")

dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/engine.lua")
local T = LoadEngine()

local passed, failed = 0, 0
local function check(label, got, want)
	if got == want then
		passed = passed + 1
	else
		failed = failed + 1
		print(string.format("FAIL %-58s\n  got = %s\n  want= %s", label, tostring(got), tostring(want)))
	end
end

local CASES = {
	-- Cycle 39: Questions, proposals & else-wh
	{ "do you know if the server is back up?", "サーバーが復旧しているかどうか知っていますか？" },
	{ "can you show me how to do this mechanic?", "このギミックのやり方を教えてもらえますか？" },
	{ "why don't we try hard mode tonight?", "今夜ハードモードを試しませんか？" },
	{ "why don't you switch to a healer?", "ヒーラーに切り替えてみませんか？" },
	{ "what else do we need for this trial?", "この試練のために他に何が必要ですか？" },
	{ "who else is coming to the raid?", "他に誰がレイドに来ていますか？" },
	{ "where else can I farm this lead?", "他にどこでこの手がかりを集められますか？" },
	{ "how many more people do we need?", "あと何人の人々が必要ですか？" },
	{ "which one of these sets is better for pvp?", "これらのセットのうちどれがPvPにもっと良いですか？" },
	{ "what kind of build are you running?", "どんなビルドを使っていますか？" },

	-- Cycle 40: Quantities, ranges & frequencies
	{ "you need at least 80k dps for this trial", "この試練のために少なくとも80kDPSが必要です" },
	{ "it will take at most 20 minutes", "最大20分かかります" },
	{ "fewer than 5 people signed up for the raid", "5人未満がレイドのために登録しました" },
	{ "the raid is between 8 and 10 pm", "レイドは8と午後10時の間にあります" },
	{ "the boss spawns adds every 30 seconds", "30秒ごとにボスは雑魚を湧かせます" },
	{ "he checks the guild trader every other day", "彼はギルドトレーダーを1日おきに確認します" },
	{ "there are dozens of chests in this zone", "このゾーンに何十もの宝箱があります" },
	{ "about 20 percent of the boss hp is left", "ボスHPの約20パーセントは残っています" },

	-- Cycle 41: Compound prepositions & discourse markers
	{ "the raid is cancelled due to server maintenance", "レイドはサーバーメンテナンスのせいでキャンセルされています" },
	{ "other than the last boss, this trial is easy", "最終ボス以外は、この試練は簡単です" },
	{ "on top of that, the loot drop rate is awful", "それに加えて、ドロップ品割合はひどいです" },
	{ "in addition to gold, you also get event tickets", "ゴールドに加えて、あなたもイベントチケットを手に入れます" },
	{ "in other words, don't stand in stupid", "言い換えると、危険範囲に立たないでください" },

	-- Cycle 42: Adjective + preposition collocations & thanks for being
	{ "we are short on healers right now", "今すぐ私たちはヒーラーが不足しています" },
	{ "this build is capable of hitting 100k dps", "このビルドは100k DPSを叩くことができます" },
	{ "thanks for being patient with a new tank", "新しいタンクと我慢強くていてくれてありがとう" },
	{ "he got mad at the healer for no reason", "彼はヒーラーに理由もなく怒りました" },
	{ "I am jealous of your radiant apex mount", "あなたのラディアントアペックスマウントがうらやましいです" },
	{ "she is really good at calling out mechanics", "彼女はギミックをコールすることが本当に得意です" },
	{ "this skill is great for clearing trash mobs", "このスキルは雑魚敵をクリアすることに向いています" },

	-- Cycle 43: Advanced verb patterns & passives
	{ "this set is meant to be used by tanks", "このセットはタンクに使われることになっています" },
	{ "pugs tend to skip the optional bosses", "野良が任意なボスを飛ばす傾向があります" },
	{ "we failed to burn the boss before the second phase", "2番目の段階の前にボスに火力を集中するのに失敗しました" },
	{ "don't pretend to know the mechanics", "ギミックを知っているふりをしないでください" },
	{ "it turned out that the server was actually down", "サーバーは実はダウンしていたことが分かりました" },
	{ "this armor is made of rubedite", "この防具はルベダイトでできています" },
	{ "the floor is covered in poison AoEs", "床は毒範囲攻撃で覆われています" },
	{ "that skin is locked behind vMoL", "そのスキンはvMoLのクリアが条件になっています" },
	{ "the boss is immune to stuns and roots", "ボスはスタンと拘束に耐性があります" },
	{ "the dungeon queue is taking forever tonight", "今夜ダンジョンキューはとても長い時間がかかっています" },
	{ "the group fell apart after three wipes", "グループは全滅×3の後で崩壊しました" },
	{ "she happened to have a spare motif in her bank", "たまたま彼女は彼女の銀行で予備のスタイルを持っていました" },

	-- Cycle 44: Deep ESO practical chat
	{ "put up barrier right before the big blast", "大きい爆発の直前に障壁を張ってください" },
	{ "does anyone have an armory assistant I can use?", "誰か私が使える武器庫助手を持っていますか？" },
	{ "what companion is best for soloing vet arenas?", "どんなコンパニオンがベテランアリーナをソロでやることに一番向いていますか？" },
	{ "Isobel is great as a tank companion", "イソベルはタンクコンパニオンとしてすごいです" },
	{ "don't forget to pick up your endeavors today", "今日あなたのエンデバーを受けるのを忘れないでください" },
	{ "watch for the bomber on the flag!", "旗でボマーを警戒してください！" },
	{ "repair the inner postern before EP pushes back", "エボンハート・パクトが押し返す前に、内門の通用門を修理してください" },
	{ "the golden vendor has Zaan helm this weekend", "今週末黄金の商人はザーンのヘルムを持っています" },
	{ "I finally got my Grand Master Crafter title!", "ついにグランドマスタークラフター称号を手に入れました！" },
	{ "congrats on the trifecta clear, well deserved!", "トリフェクタ達成おめでとう、当然の成果です！" },
}

for _, c in ipairs(CASES) do
	check(c[1], T.Translate(c[1]), c[2])
end

-- Cycle 45: Ja->En outgoing chat translation improvements (Wave 5)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_EN_CASES = {
	{ "装備を修理してきます", "going to repair gear" },
	{ "スキルを変更しています", "changing skill" },
	{ "クエストを受けました", "picked up quest" },
	{ "ここに来ていただけますか？", "could you come here?" },
	{ "気をつけてください", "be careful" },
	{ "大丈夫ですか？", "are you okay?" },
	{ "よくわかりません", "I don't really understand" },
	{ "次のボスに行きましょう", "let's go to next boss" },
	{ "ハードモードをやりますか？", "are we doing HM?" },
	{ "回線が重いです", "I'm lagging" },
	{ "落ちました、すぐ戻ります", "I crashed, brb" },
}
for _, c in ipairs(JA_EN_CASES) do
	check("ja->en: " .. c[1], T.TranslateJaToEn(c[1]), c[2])
end

-- User dictionary precedence check
T.SetUserEntries({ rubedite = "n:赤鉄" })
check("user override rubedite", T.Translate("this armor is made of rubedite"), "この防具は赤鉄でできています")
T.SetUserEntries({})

print(string.format("wave5_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
