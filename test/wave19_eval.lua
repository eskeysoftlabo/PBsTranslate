-- Wave 19 evaluation suite (Cycles 176-185):
--  176. spend/busy+gerund & get/have+pp ("get <O> wiped" adversative passive fix, "dungeon finder queue", "spent 3 hours farming", "busy organizing", "worth running")
--  177. Opinions, agreement & conjecture ("sounds/looks/feels like <cl>", "depends on whether <cl>", "no way <cl>!", "I doubt that <cl>", "for an eternity")
--  178. ESO Plus, Endeavors, Assistants & PTS ("ESO Plus free trial", "Seals of Endeavor", "ragpicker", "crown sale", "armory slots", "character slot", "deployed a hotfix", "crash" noun)
--  179. ESO fishing, justice & thieving ("run to -> 走る", "outlaws refuge", "launder stolen motifs", "thieves trove", "foul water", "ocean holes", "Artaeum Pickled Fish Bowl")
--  180. Short & wh-questions ("how often", "how long ago", "since when", "who/where else", "how come", "how many more")
--  181-184. Role-split calls & encouragement ("focus the archer -> 集中攻撃", "that's rough", "better luck next time", "don't beat yourself up", "it's just a game", "take a breather", "hang in there")
--  185. Ja -> En outgoing chat (Wave 16)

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
	-- Cycle 176: spend/busy+gerund & get/have+pp
	{ "I spent three hours farming vMA and still no inferno staff!", "vMAを周回するのに、3時間使いました、まだ業火の杖がありません！" },
	{ "I was busy organizing my guild bank all evening", "ギルド銀行を一晩中整理するので忙しかったです" },
	{ "I had my armor crafted by a guildmate yesterday", "昨日ギルドメンバーで防具をクラフトしてもらいました" },
	{ "That dungeon is definitely worth running for the monster mask", "そのダンジョンは絶対にモンスターマスクのために周回する価値があります" },
	{ "I wasted an hour waiting in the dungeon finder queue", "ダンジョンファインダーのキューで待つのに、1時間無駄にしました" },
	{ "We got our whole group wiped by a single lag spike!", "一つのラグスパイクで全体のグループを全滅されました！" },

	-- Cycle 177: Opinions, agreement & conjecture
	{ "I completely agree with you about the new set", "完全に新しいセットについてあなたに同意します" },
	{ "It really depends on whether your group has a zenkosh dk", "あなたのグループはゼンコシュドラゴンナイトを持っているかどうかによります" },
	{ "I doubt that they will buff nightblade next patch", "彼らがナイトブレードを次のパッチで強化すると疑います" },
	{ "Sounds like your internet is acting up again", "あなたのインターネットはまた調子が悪くなっているみたいですね" },
	{ "Looks like the queue finally popped!", "キューはついにマッチしたみたいですね！" },
	{ "Feels like we have been farming this lead for an eternity", "この手がかりを永遠のように長い間集めている気がします" },
	{ "No way that drop rate is actually 5%!", "ドロップ率は実は5%だなんてありえません！" },
	{ "To be honest, I prefer soloing arenas over pugging dungeons", "正直に言うと、ダンジョンを野良で行くことよりソロアリーナの方が好きです" },

	-- Cycle 178: ESO Plus, Endeavors, Assistants & PTS
	{ "Remember to do your daily endeavors and weekly endeavors for Seals of Endeavor!", "忘れずに努力の証のために毎日のエンデバーと毎週のエンデバーをしてください！" },
	{ "I am waiting for the next crown sale before buying extra armory slots", "追加の武装スロットを買う前に次のクラウンセールを待っています" },
	{ "Did anyone test the new trial sets on the PTS yet?", "誰か、まだPTSで新しい試練セットをテストしましたか？" },
	{ "They just deployed a hotfix for the dungeon finder crash", "彼らはさっきダンジョンファインダークラッシュのために緊急修正を適用しました" },
	{ "I need one more character slot so I can make an arcanist tank", "あとキャラクタースロット×1が必要ですので、アルカニストタンクを作れます" },
	{ "You get double bank space and the craft bag with ESO Plus", "ESO Plusで二倍の銀行容量とクラフトバッグを手に入れます" },

	-- Cycle 179: ESO fishing, justice & thieving
	{ "Run to the outlaws refuge before the guard catches you!", "衛兵があなたを捕まえる前に、無法者の隠れ家に走ってください！" },
	{ "You can launder stolen motifs at the fence in the refuge", "盗品商で隠れ家で盗品のスタイルをロンダリングできます" },
	{ "I found a purple furnishing plan inside a thieves trove!", "盗賊の宝の中で紫家具の設計図を見つけました！" },
	{ "Don't forget to eat Artaeum Pickled Fish Bowl for better rare fish RNG", "もっといいレア魚運のためにアルテウムの魚漬けボウルを食べるのを忘れないでください" },

	-- Cycle 180: Short & wh-questions
	{ "Who else needs the daily pledge before reset?", "他に誰がリセットの前に毎日の誓約が必要ですか？" },
	{ "Where else can I farm platinum dust efficiently?", "他にどこでプラチナの塵を効率的に周回できますか？" },
	{ "How come the boss didn't spawn this time?", "どうして今回ボスは湧きませんでしたか？" },
	{ "Since when did they change the drop rate on that lead?", "彼らはその手がかりでいつからドロップ率を変えましたか？" },
	{ "How long ago did the world boss die?", "ワールドボスはどのくらい前に死にましたか？" },
	{ "How often does the luxury furnisher show up?", "高級家具商人はどのくらいの頻度で来ますか？" },
	{ "How many more runs do we need for the achievement?", "実績のためにあといくつの周回が必要ですか？" },

	-- Cycles 181-184: Role-split calls & encouragement
	{ "Tanks grab the side bosses, healers stay center, dps burn the main boss!", "タンクがサイドボスを掴みます、ヒーラーが中央にいます、DPSはメインのボスを一気に削ります！" },
	{ "Left side interrupt the caster, right side focus the archer!", "左側は詠唱敵を妨害します、右側は弓兵を集中攻撃します！" },
	{ "Nobody move until the freeze mechanic finishes!", "凍りギミックが終わるまで、誰も動きません！" },
	{ "That's rough, better luck next time!", "それはきついですね、次はうまくいくといいですね！" },
	{ "Don't beat yourself up, everyone messes up that mechanic at first", "自分を責めないでください、みんなはそのギミックを最初は失敗します" },
	{ "Hey, it's just a game, take a breather and we'll try again tomorrow", "やあ、たかがゲームですから、少し息抜きしてください、明日また試します" },
	{ "I'm so tilted right now, we wiped at 0.5% on hard mode!", "今すぐ私はとてもイライラしています、私たちは0.5%でハードモードで全滅しました！" },
	{ "Hang in there, the last 10% is always the hardest part", "頑張って耐えてください、最後の10%はいつも一番難しい部分です" },
}

for _, c in ipairs(CASES) do
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
end

-- Cycle 185: Ja -> En outgoing chat (Wave 16)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "キューがついにマッチしたみたいですね！", "looks like the queue finally popped" },
	{ "ESO Plusの無料トライアルは今やっていますか？", "is the ESO Plus free trial active right now?" },
	{ "誰か解体助手を出してもらえますか？", "can someone pull out a ragpicker?" },
	{ "無法者の隠れ家に急いで逃げてください！", "run to the outlaws refuge quickly" },
	{ "メンテナンスが終わるまであとどのくらいかかりますか？", "how much longer until maintenance is over?" },
	{ "それはきついですね、次はうまくいくといいですね！", "that's rough, better luck next time" },
	{ "自分を責めないでください", "don't beat yourself up" },
	{ "少し息抜きしましょう", "let's take a breather" },
	{ "頑張って耐えてください", "hang in there" },
}

for _, c in ipairs(JA_CASES) do
	local got = T.TranslateJaToEn(c[1])
	check(c[1], got, c[2])
end

print(string.format("wave19_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
