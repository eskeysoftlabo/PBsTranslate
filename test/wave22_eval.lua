-- Wave 22 evaluation suite (Cycles 206-215):
--  206. Causative & preventive ("stop/prevent/keep <O> from <V-ing>", "makes the boss fight much easier", "allows you to survive")
--  207. Negative inversion & cleft ("Never have I seen ...", "What I meant was that ...", "Truth be told", "four-man dungeons")
--  208. ESO Skills & Combat Rotation ("keep <skill> up" -> 維持する, "flail", "barbed trap", "bound armaments", "crystal frags", "radiant oppression", "noxious breath", "burst windows", "line up")
--  209. ESO Seasonal Events & Rewards ("jubilee cake", "Whitestrake's Mayhem", "doubles" transitive, "Zeal of Zenithar", "Jester's Festival", "Indrik feathers")
--  210. Probability, frequency & approximation ("more often than not", "nine times out of ten", "give or take", "once in a blue moon", "every single time")
--  211-212. Troubleshooting, Voice Chat & Etiquette ("infinite load screen" + hit->遭遇する, "desyncing", "echoing", "cutting out", "ninja pull", "controller disconnected", "crashed to desktop")
--  215. Ja -> En outgoing chat (Wave 19)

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
	-- Cycle 206: Causative & preventive
	{ "Nothing can stop us from clearing this dungeon tonight", "何も私たちが今夜このダンジョンをクリアするのを止められません" },
	{ "The lag prevented me from blocking the heavy attack", "ラグは重攻撃をブロックするのを妨げました" },
	{ "Keep the adds from reaching the healer", "雑魚がヒーラーに届くのを妨げてください" },
	{ "That shield makes the boss fight much easier", "その盾はボス戦をずっと簡単にします" },
	{ "This buff allows you to survive the one-shot mechanic", "このバフはあなたが即死ギミックを生き残ることができるようにします" },

	-- Cycle 207: Negative inversion & cleft
	{ "Never have I seen such bad RNG in a trial", "試練でそんな悪い運を見たことがありません" },
	{ "The thing is that we need more cleave damage on adds", "実は雑魚でもっと対象の周囲も巻き込むダメージが必要です" },
	{ "What I meant was that we should stack on the right", "言いたかったのは右に固まるべきだということでした" },
	{ "Truth be told, I prefer four-man dungeons over trials", "正直なところ、試練より4人用ダンジョンの方が好きです" },

	-- Cycle 208: ESO Skills & Combat Rotation
	{ "Build three crux with flail before casting fatecarver", "フェイトカーバーを唱える前にフレイルでクラックス×3を溜めてください" },
	{ "Keep barbed trap and unstable wall up at all times", "有刺の罠と不安定な壁を常に維持してください" },
	{ "Templar spams puncturing sweep and uses radiant oppression in execute", "テンプラーは穿刺なぎ払いをスパムして、処刑フェーズで栄光の圧制を使います" },
	{ "Fire crystal frags whenever it procs and keep bound armaments active", "それが発動するときはいつでも、水晶の断片を発動してください、束縛の武具を活発に保ってください" },
	{ "Warden needs to line up subterranean assault with burst windows", "ワーデンはバーストタイミングで地底の襲撃を合わせる必要があります" },
	{ "Dragonknight keeps noxious breath up and casts molten whip", "ドラゴンナイトは有害な息吹を維持して、溶岩の鞭を唱えます" },

	-- Cycle 209: ESO Seasonal Events & Rewards
	{ "Anniversary Jubilee starts tomorrow, grab your jubilee cake!", "明日アニバーサリー・ジュビリーは始まります、ジュビリーケーキを掴んでください！" },
	{ "Do not forget to spend your event tickets at the Impresario", "支配人であなたのイベントチケットを使うのを忘れないでください" },
	{ "Zeal of Zenithar is great for farming daily coffers and master writs", "ゼニタールの信仰心は毎日の保管箱と上級依頼を周回することに向いています" },
	{ "Jester's Festival and New Life Festival give easy event tickets", "道化師祭りとニューライフ・フェスティバルが簡単なイベントチケットをあげます" },

	-- Cycle 210: Probability, frequency & approximation
	{ "Nine times out of ten, it is a tank mechanic", "十中八九、それはタンクギミックです" },
	{ "It takes roughly twenty minutes, give or take", "約20分かかります、だいたい" },
	{ "That rare motif drops once in a blue moon", "そのレアなスタイルはごくまれにドロップします" },
	{ "Every single time I queue as DPS, it takes forever", "私がDPSとしてキューに入るときはいつでも、それはとても長い時間がかかります" },

	-- Cycles 211-212: Troubleshooting, Voice Chat & Etiquette
	{ "Sorry I hit an infinite load screen, restarting my game", "ごめんなさい、無限ロード画面に遭遇します、私のゲームを再起動しています" },
	{ "I am rubberbanding and desyncing hard in Cyrodiil right now", "ラグによる引き戻しで、今すぐシロディールで一生懸命同期ズレしています" },
	{ "Hey your mic is echoing, can you switch to push to talk?", "やあ、あなたのマイクはエコーがかかっています、プッシュトゥトークに切り替えてもらえますか？" },
	{ "You are cutting out in Discord, I think your mic is muted", "あなたはDiscordで途切れています、私はあなたのマイクがミュートされていると思います" },
	{ "Please do not ninja pull before the tank is ready", "タンクが準備できる前に、勝手に先釣りしないでください" },
	{ "My controller disconnected mid-fight and I crashed to desktop", "私のコントローラーは戦闘中に切断して、デスクトップに強制終了しました" },
}

for _, c in ipairs(CASES) do
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
end

-- Cycle 215: Ja -> En outgoing chat (Wave 19)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "こんな悪い運は見たことがありません", "never have I seen such bad RNG" },
	{ "正直なところ4人用ダンジョンの方が好きです", "truth be told, I prefer 4-man dungeons" },
	{ "有刺の罠と不安定な壁を維持してください", "keep barbed trap and unstable wall up" },
	{ "イベントチケットを支配人で使ってください", "spend your event tickets at the Impresario" },
	{ "ホワイトストレークの騒乱が始まります", "Whitestrake's Mayhem is starting" },
	{ "十中八九タンクギミックです", "nine times out of ten it's a tank mechanic" },
	{ "無限ロード画面に遭遇しました", "I hit an infinite load screen" },
	{ "マイクにエコーがかかっています", "your mic is echoing" },
	{ "プッシュトゥトークに切り替えてもらえますか？", "can you switch to push to talk?" },
	{ "Discordで声が途切れています", "you are cutting out in Discord" },
	{ "マイクがミュートになっていますよ", "your mic is muted" },
	{ "勝手に先釣りしないでください", "please don't ninja pull" },
	{ "偽タンクを引きました", "we got a fake tank" },
	{ "デスクトップに強制終了しました", "I crashed to desktop" },
}

for _, c in ipairs(JA_CASES) do
	local got = T.TranslateJaToEn(c[1])
	check(c[1], got, c[2])
end

print(string.format("wave22_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
