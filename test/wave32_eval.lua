-- Wave 32 evaluation suite (Cycles 306-315 — Console Chat, Cyrodiil Shorthand & Gamer Slang):
--  306. Copula/subject drop & console shorthand ("u ready for the next pull?", "need rez on crown", "red pushing chal fd", "blue capping arri farm", "boss almost dead")
--  307. Cyrodiil & IC ultra-shorthand ("nice hold", "sej flagged", "ride over", "sewer run", "ic boss farm", "volendrung")
--  308. Modern gamer slang ("lowkey", "slaps", "got cooked", "clear pull", "throwing", "vote kick", "popped off", "huge clutch")
--  309. Colloquial contractions ("ain't no way <cl>", "i dunno", "one tapped", "whatcha running on your back bar?", "aight bet")
--  310. Combat phrasal verbs ("peel for the healer", "bail out of the keep")
--  315. Ja -> En outgoing chat (Wave 28)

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

T.SetCyrodiilPriority(true)
local CASES = {
	-- Cycle 306: Copula / subject drop in console chat
	{ "u ready for the next pull?", "次のプルのために準備ができていますか？" },
	{ "he dead, need rez on crown", "彼は死んでいます、グループリーダーで蘇生が必要です" },
	{ "red pushing chal fd right now", "パクトは今すぐチャルマン砦の正門を攻めています" },
	{ "blue capping arri farm, watch out", "カバナント勢がアリウス砦農場を占領しています、気をつけて" },
	{ "boss almost dead, burn it down!", "ボスはほとんど死んでいます、それを一気に倒してください！" },

	-- Cycle 307: Cyrodiil / IC ultra-shorthand
	{ "volendrung spawned near ash, grab the hammer!", "ヴォレンドラングはアッシュ砦の近くで湧きました、ヴォレンドラングを掴んでください！" },
	{ "huge defense tick at chalman, nice hold everyone!", "チャルマン砦に巨大な防衛ティック、ナイス防衛、みんな！" },
	{ "sej flagged, port to bleaks and ride over", "セヤヌス基地は占領開始です、侵入者の基地にポートしてください、馬で向かってください" },
	{ "anyone doing sewer run or ic boss farm?", "誰かが下水道周回かICボス周回をしていますか？" },

	-- Cycle 308: Modern gamer slang
	{ "lowkey this new build slaps in battlegrounds", "密かに、この新しいビルドはバトルグラウンドでめちゃくちゃ強いです" },
	{ "ngl we got cooked on that last fight", "正直、その最後の戦いでボコボコにされました" },
	{ "he is throwing on purpose, vote kick him", "彼はわざとトロールしています、彼を追放投票してください" },
	{ "that healer popped off in execute, huge clutch", "そのヒーラーは処刑フェーズで大活躍しました、神がかったナイスプレイ" },

	-- Cycle 309: Colloquial contractions & shorthand
	{ "ain't no way we wiped at 1 percent again", "また1パーセントで全滅したなんてありえません" },
	{ "i dunno what happened, i just got one tapped", "知りません、何があったのですか、ちょうど一撃で倒されました" },
	{ "whatcha running on your back bar?", "裏バーで何を使っていますか？" },
	{ "aight bet, i am bout to swap to my healer", "了解、任せろ、ヒーラーに切り替えるところです" },

	-- Cycle 310: Combat phrasal verbs
	{ "gotcha, i will peel for the healer", "了解、ヒーラーを援護します" },
	{ "bail out of the keep", "砦から撤退してください" },
}

for _, c in ipairs(CASES) do
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
end
T.SetCyrodiilPriority(false)

-- Cycle 315: Ja -> En outgoing chat (Wave 28)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "グループを探しています", "x" },
	{ "次のプルの準備はいいですか？", "u ready for the next pull?" },
	{ "グループリーダーのところで蘇生が必要です", "need rez on crown" },
	{ "パクトが今チャルマン正門を攻めています", "red pushing chal fd right now" },
	{ "ナイス防衛です、みんな", "nice hold everyone!" },
	{ "セヤヌス基地が占領開始されました", "sej flagged" },
	{ "下水道周回かICボス周回しませんか？", "anyone doing sewer run or ic boss farm?" },
	{ "このビルドめっちゃ強いです", "lowkey this build slaps" },
	{ "さっきの戦闘でボコボコにされました", "ngl we got cooked on that fight" },
	{ "ヒーラーが処刑フェーズで大活躍しました", "healer popped off in execute" },
	{ "一撃で倒されました", "I just got one tapped" },
	{ "裏バーで何を使っていますか？", "whatcha running on your back bar?" },
	{ "ヒーラーを援護します", "I'll peel for the healer" },
	{ "砦から撤退してください", "bail out of the keep" },
}

for _, c in ipairs(JA_CASES) do
	local got = T.TranslateJaToEn(c[1])
	check(c[1], got, c[2])
end

print(string.format("wave32_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
