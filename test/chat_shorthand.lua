-- MMO chat shorthand, telegraphic English, discourse markers, and ESO callouts.
-- Run with Lua 5.4 or LuaJIT from the addon directory: lua test/chat_shorthand.lua
dofile("test/engine.lua")
local T = LoadEngine()

-- { input, expectedNormal, expectedCyrodiil (optional; defaults to expectedNormal) }
local cases = {
	-- LFG / recruitment / role shorthand / availability
	{ "lf1t 1h 2dd vrg hm", "vRGハードモード、タンク1人・ヒーラー1人・DPS2人募集" },
	{ "lf2m vcr+0 need tank and heal", "vCR+0、あと2人募集、タンクとヒーラーが必要です" },
	{ "lfm rnd normal", "ランダムノーマルダンジョン、メンバー募集中" },
	{ "need 1t 1h for vdsa", "vDSA用にタンク1人・ヒーラー1人が必要です" },
	{ "can tank or heal", "タンクができます、それとも回復できます" },
	{ "got room for 1 more?", "あと1人入れますか？" },
	{ "x for vka", "vKAの招待希望（x）" },
	{ "+ for dolmen", "ドルメンの招待希望（+）" },
	{ "still need tank?", "まだタンクが必要ですか？" },
	{ "still lfm?", "まだメンバー募集中ですか？" },
	{ "full now sry", "今は満員です、ごめんなさい" },
	{ "spot open?", "枠は空いていますか？" },

	-- Trade / economy shorthand
	{ "wts motif 50k pst", "スタイルを50kで売りたいです、ささやいてください" },
	{ "wtb 200 dreugh wax cod", "200個のドレウグのワックスを代金引換で買いたいです" },
	{ "pc on this pls", "これの相場を教えてください" },
	{ "pc this", "これの相場を教えてください" },
	{ "pc dreugh wax", "ドレウグのワックスの相場を教えてください" },
	{ "pc on kuta", "クタの相場を教えてください" },
	{ "price check on rosin", "ロジンの相場を教えてください" },
	{ "cod me 10k", "10kの代金引換で送ってください" },
	{ "free to good home", "大事にしてくれる人に無料で譲ります" },

	-- Movement / AFK / timers / readiness
	{ "omw to roe", "ローベック砦に向かっています", "ローベック砦に向かっている途中" },
	{ "on my way to keep", "砦に向かっています", "砦に向かっている途中" },
	{ "brb 5 mins", "5分ほどすぐ戻ります" },
	{ "afk 2m", "2分ほど離席します" },
	{ "gtg soon sry", "もうすぐ行かないと、ごめんなさい" },
	{ "back, sry for wait", "戻りました、お待たせしてごめんなさい" },
	{ "back sry for wait", "戻りました、お待たせしてごめんなさい" },
	{ "back soon", "すぐ戻ります" },
	{ "back up pls", "下がってください" },
	{ "back off", "下がってください" },
	{ "ready when u r", "あなたが準備できたらこちらも準備OKです" },
	{ "pulling in 3", "あと3秒で釣ります" },
	{ "all to roe now", "今すぐ全員ローベック砦へ" },

	-- Combat / dungeon / status callouts
	{ "stuck in load screen", "ロード画面で固まっています" },
	{ "dc ed sry", "切断されました、ごめんなさい" },
	{ "dc'd sry", "切断されました、ごめんなさい" },
	{ "lagging so bad rn", "今すごくラグいです" },
	{ "cant rez in combat", "戦闘中は蘇生できません" },
	{ "oos", "スタミナ切れ" },
	{ "dont stand in stupid", "危険範囲に立たないでください" },
	{ "watch aoe", "範囲攻撃に気をつけてください" },
	{ "bash boss", "ボスを妨害してください" },
	{ "lost taunt", "挑発が外れました" },
	{ "healer down", "ヒーラーが倒れました" },
	{ "tank down rez pls", "タンクが倒れました、蘇生してください" },
	{ "hs here", "ここに重い袋があります" },
	{ "wb up?", "ワールドボスは湧いていますか？" },
	{ "couldnt heal u, out of range", "あなたを回復できませんでした、射程外です" },
	{ "too far for heals", "回復するには遠すぎます" },
	{ "out of range", "射程外です" },
	{ "los me", "私との射線が切れています" },

	-- Discourse markers / telegraphic clauses / colloquial got
	{ "idk what to do", "何をするべきか分かりません" },
	{ "tbh idk if we can clear", "正直に言うと、私たちがクリアできるかどうか分かりません" },
	{ "imo tank should hold boss", "私の考えでは、タンクはボスを引きつけるべきです" },
	{ "gg wp all", "お疲れさまでした、ナイスプレイ、皆さん" },
	{ "mb didnt see aoe", "ごめん、範囲攻撃を見ませんでした" },
	{ "sry missed mech", "ごめんなさい、ギミックを逃しました" },
	{ "u got food?", "料理を持っていますか？" },
	{ "got any pots?", "ポーションを持っていますか？" },
	{ "need repair?", "修理が必要ですか？" },
	{ "anyone got merchant?", "誰かが商人を持っていますか？" },
	{ "u there?", "いますか？" },
	{ "my first time here", "ここは初めてです" },
	{ "never done this vet before", "以前このベテランをしたことがありません" },
	{ "been waiting 20 mins", "20分間待っています" },
	{ "gonna grab food real quick", "すぐ料理を取ってくるつもりです" },
	{ "wanna run another?", "もう1回周回したいですか？" },
	{ "w/o food", "料理なしで" },

	-- Cyrodiil / PvP shorthand (works cleanly both outside and inside Cyrodiil)
	{ "inc 10+ ad roe fd", "ローベック砦の正門にアルドメリ・ドミニオン10人以上インカミング" },
	{ "20+ blues inc chal bd", "チャルマン砦の裏門にカバナント勢20人以上インカミング" },
	{ "ep pushing ales", "エボンハート・パクトがアレスウェル砦を攻めています" },
	{ "dc on chal fd", "ダガーフォール・カバナントがチャルマン砦の正門にいます" },
	{ "need camp at roe", "ローベック砦で前線キャンプが必要です" },
	{ "camp up at chal", "チャルマン砦に前線キャンプが建っています" },
	{ "fd at 50%", "正門は50%です" },
	{ "inner at 30%", "内門は30%です" },
	{ "outer open", "外壁は破られています" },
	{ "walls down at roe", "ローベック砦の壁が破られました" },
	{ "zerg heading to sej", "大集団がセヤヌス基地に向かっています" },
	{ "scroll heading to fare", "エルダースクロールがフェアユール砦に向かっています", "星霜の書がフェアユール砦に向かっています" },
}

local checks, failures = 0, 0
local function check(ok, label)
	checks = checks + 1
	if not ok then
		failures = failures + 1
		print("FAIL " .. label)
	end
end

for _, cyro in ipairs({ false, true }) do
	T.SetCyrodiilPriority(cyro)
	for _, c in ipairs(cases) do
		local want = (cyro and c[3]) or c[2]
		for _, input in ipairs({ c[1], string.upper(c[1]) }) do
			local got, stats = T.Translate(input)
			check(got == want and stats.unknown == 0,
				string.format("[%s] %s -> %s (want %s, unknown=%d)", tostring(cyro), input, got, want, stats.unknown))
		end
	end
end

-- Ordinary lines the frames must not claim: "pc" the computer, "back" the direction.
local plain = {
	"pc is better than ps5", "pc players are here", "pc players", "pc or console?", "pc version",
	"pc on the build is better", "back me up", "back left", "back to roe", "back off the boss",
}
for _, cyro in ipairs({ false, true }) do
	T.SetCyrodiilPriority(cyro)
	for _, line in ipairs(plain) do
		for _, input in ipairs({ line, string.upper(line), (line:gsub("%f[%a]%a", string.upper)) }) do
			local got = T.Translate(input)
			check(not got:find("相場", 1, true) and not got:find("戻りました", 1, true),
				string.format("[%s] left alone: %s -> %s", tostring(cyro), input, got))
		end
	end
end

-- User dictionary must always take precedence over ChatEngine frames.
T.SetCyrodiilPriority(false)
T.SetUserEntries({ oos = "x:ユーザー指定OOS", ["healer"] = "n:癒やし手", ["pc"] = "n:パソコン" })
check(T.Translate("oos") == "ユーザー指定OOS", "user overrides oos")
check(T.Translate("healer down"):find("癒やし手", 1, true) ~= nil, "user overrides healer in callout")
check(T.Translate("pc on this pls"):find("パソコン", 1, true) ~= nil, "user overrides pc in trade frame")
T.SetUserEntries({})

-- Item links survive inside new trade / PC frames byte for byte.
local link = "|H1:item:54321:0|h[Dreugh Wax]|h"
local wtsLink = T.Translate("wts " .. link .. " 50k pst")
check(wtsLink:find(link, 1, true) ~= nil and wtsLink:find("50k", 1, true) ~= nil, "item link preserved in wts price frame: " .. wtsLink)
local pcLink = T.Translate("pc on " .. link .. " pls")
check(pcLink:find(link, 1, true) ~= nil and pcLink:find("相場", 1, true) ~= nil, "item link preserved in pc frame: " .. pcLink)

-- Existing non-LFG meaning of "1h" (one-handed weapon) stays untouched outside LFG.
check(T.Translate("1h") == "片手武器", "standalone 1h remains one-handed weapon")

print(string.format("chat shorthand: %d checks, %d failures", checks, failures))
if failures > 0 then os.exit(1) end
