-- PB's Translate -- Wave 3 (Cycles 23-30) Regression Suite (v1.6.0-dev)
--
-- Locks in representative improvements across Cycles 23-29:
--  23. Gerunds, be used to <V-ing>, feel like <V-ing>, how/what about <V-ing>, ToPlain suru fix
--  24. Time expressions, schedules, since <time>, pretty <adj>
--  25. ESO classes, skills, morphs, scribing, mundus & buffs
--  26. ESO zones, overland world events (<event> up in <place>), "<dur> left", appreciate it
--  27. Conditionals, wishes & concessions (if only, even when, whether or not, just in case, would you mind if)
--  28. Spoken English reductions (imma, ima, outta, whatcha, tryna, finna, musta, ya'll)
--  29. Punctuation/edge cases (-- separator, parentheses, UTF-8 safety, user overrides)

dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/engine.lua")
local T = LoadEngine()

local passed, failed = 0, 0
local function check(label, got, want)
	if got == want then
		passed = passed + 1
	else
		failed = failed + 1
		print(string.format("FAIL %-50s\n  got = %s\n  want= %s", label, tostring(got), tostring(want)))
	end
end

local CASES = {
	-- Cycle 23: Gerunds, be used to, feel like, how/what about, ToPlain suru fix
	{ "she is used to healing hard mode raids", "彼女はハードモードレイドを回復することに慣れています" },
	{ "we ended up wiping at 2 percent!", "2パーセントで全滅することになりました！" },
	{ "I feel like doing some battlegrounds tonight", "今夜バトルグラウンドをしたいです" },
	{ "I do not feel like farming mats right now", "今すぐ素材を周回したくないです" },
	{ "how about doing a quick random normal?", "素早いランダムノーマルダンジョンをするのはどうですか？" },
	{ "what about running vCR+0 after this?", "これの後にvCR+0を周回するのはどうですか？" },
	{ "I am tired of farming this dungeon every day", "毎日このダンジョンを周回することに飽きています" },
	{ "I am looking forward to trying the new trial", "新しい試練を試すことを楽しみにしています" },
	{ "thanks for explaining the mechanics so clearly", "ギミックをとてもはっきりと説明してくれてありがとう" },

	-- Cycle 24: Time expressions, schedules & since
	{ "the raid starts in half an hour", "レイドは30分後に始まります" },
	{ "we have been stuck on this boss for over an hour", "私たちはこのボスで1時間以上詰まっていました" },
	{ "at the end of the fight, burn the boss hard", "戦いの終わりに、一生懸命ボスに火力を集中してください" },
	{ "we have been waiting since 8:30", "8:30から待っています" },
	{ "he showed up right on time for the raid", "彼はレイドのためにちょうど時間通りに来ました" },
	{ "as of today, the new dlc is live", "今日から、新しいDLCはライブです" },
	{ "until further notice, raids are paused for the holidays", "追って通知があるまで、レイドが休日のために一時停止されています" },

	-- Cycle 25: ESO classes, skills, morphs, scribing & buffs
	{ "which morph of fatecarver should I pick?", "フェイトカーバーのどの派生を選ぶべきですか？" },
	{ "we need a cro tank with saxhleel and turning tide", "サクスリールとターニングタイドでネクロマンサータンクが必要です" },
	{ "put wall of elements on your back bar", "裏バーに属性の壁を置いてください" },
	{ "who is providing major courage in this group?", "誰がこのグループで勇気(強)を提供していますか？" },
	{ "where do I get more luminous ink for scribing?", "書記のためにどこでもっとルミナスインクを手に入れますか？" },
	{ "which grimoire is best for a tank?", "どのグリモアがタンクに一番向いていますか？" },
	{ "use razor caltrops to apply major breach to all adds", "すべての雑魚に侵害(強)を付与するために鋭利なまきびしを使ってください" },
	{ "run shadow mundus if your crit is already high", "もしあなたのクリティカルがもう高かったら、影座のムンダスを使ってください" },
	{ "thief mundus is better for almost every dps build", "盗賊座のムンダスはほとんどすべてのDPSビルドにもっと良いです" },
	{ "slot elemental drain if your magicka sustain is low", "もしあなたのマジカリソース維持が低かったら、属性ドレインをセットしてください" },

	-- Cycle 26: ESO zones, world events & overland
	{ "anyone doing Alik'r dolmen train right now? type x for invite", "誰かが今すぐアリクル砂漠ドルメン周回をしていますか？招待希望は x と入力" },
	{ "mirrormoor incursion up in West Weald, link port!", "ウェストウィールドでミラームーアの侵略が湧いています、テレポートをリンクしてください！" },
	{ "dragon up in Northern Elsweyr!", "北エルスウェアでドラゴンが湧いています！" },
	{ "looking for guildies to do Imperial City district bosses", "インペリアルシティ地区ボスをするためにギルドメンバーを探しています" },
	{ "watching the dolmen spawn, 10 seconds left", "ドルメンが湧くのを見ています、残り10秒" },
	{ "thanks for helping with the world boss, appreciate it!", "ワールドボスを手伝ってくれてありがとう、感謝します！" },
	{ "how do I start the Gold Road main story quest?", "どうやってゴールドロードメインストーリークエストを始めますか？" },

	-- Cycle 27: Conditionals, wishes & concessions
	{ "if only we had one more healer!", "私たちにはあと1人のヒーラーがいたといいのに！" },
	{ "even when I block, that heavy attack still hurts", "私がブロックするときでさえ、その重攻撃はまだ痛みます" },
	{ "no matter what happens, do not drop taunt!", "何が起きても、挑発を切らさないでください！" },
	{ "whether or not we clear hm, this was great practice", "私たちがハードモードをクリアするかどうかにかかわらず、これはすごい練習でした" },
	{ "bring extra soul gems just in case", "追加の魂石を念のため持ってきてください" },
	{ "just in case anyone missed it, raid is at 8pm", "誰かがそれを逃した場合に備えて、レイドは8pmにあります" },
	{ "would you mind if I brought my alt?", "サブキャラを持ってきてもいいですか？" },
	{ "if you ask me, arcanist is way too strong right now", "私に言わせれば、アルカニストははるかに今すぐ強すぎます" },
	{ "if possible, could you share the quest with me?", "可能なら、私とクエストを共有してもらえますか？" },
	{ "if anything goes wrong, just reset the fight", "もし何かがうまくいかなくなったら、ちょっと戦いをリセットしてください" },
	{ "if necessary, I can swap to tank on the last boss", "必要なら、タンクに最終ボスで切り替えられます" },

	-- Cycle 28: Spoken English reductions
	{ "imma grab some food real quick", "すぐ料理を取ってくるつもりです" },
	{ "ima relog, my ui is bugged", "再ログインするつもりです、私のuiはバグっています" },
	{ "ya'll need a healer for vet pledges?", "みんなはベテランの誓いのためにヒーラーが必要ですか？" },
	{ "prolly gonna hit bed after this dungeon", "たぶん、このダンジョンの後で寝るつもりです" },
	{ "fyi the golden vendor has monster helms today", "参考までに、今日黄金の商人はモンスターヘルムを持っています" },
	{ "whatcha farming right now?", "今すぐ何を周回していますか？" },
	{ "musta missed the mechanic sry", "ギミックを逃したに違いありません、ごめんなさい" },
	{ "tryna get the oakensoul lead from murkmire", "マークマイアからオーケンソウル手がかりを手に入れようとしています" },
	{ "finna hit 100k dps on the dummy today", "今日火力測定ダミーで100kDPSを出すつもりです" },

	-- Cycle 29: Punctuation & edge cases
	{ "WTS 5x Perfect Roe (35k ea) - PMO!", "5個の完璧な魚卵を1個35kで売ります、希望価格をささやいてください！" },
	{ "100% worth it, trust me", "100%、やる価値があります、私を信頼してください" },
	{ "GG!! WP!! TY ALL!!", "お疲れさまでした！ナイスプレイ！皆さんありがとう！" },
	{ "??? what just happened ???", "何がさっき起こりましたか？" },
	{ "boss is at 15% -- burn it now!", "ボスは15%にいます、今それを一気に削ってください！" },
}

for _, c in ipairs(CASES) do
	T.SetCyrodiilPriority(false)
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
	if not T.IsValidUTF8(got) then
		failed = failed + 1
		print("FAIL invalid UTF-8 for: " .. c[1])
	end
end

-- User dictionary override check on Wave 3 additions
T.SetUserEntries({ fatecarver = "n:カスタムビーム", imma = "x:今から" })
check("user override fatecarver", T.Translate("which morph of fatecarver should I pick?"), "カスタムビームのどの派生を選ぶべきですか？")
check("user override imma", T.Translate("imma"), "今から")
T.SetUserEntries({})

print(string.format("wave3 eval: %d checks, %d failures", passed + failed, failed))
if failed > 0 then os.exit(1) end
