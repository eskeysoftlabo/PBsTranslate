-- Wave 43 evaluation suite (Cycles 416-425):
--  416. Guild onboarding & voice policy ("glad to have you with us", "listen only", "no mic required for <NP>", "trial runs")
--  417. Guild bank, roster & roles ("fill healer", "full member", "unlocks" intransitive, "mats or gold", "inactivity policy", "leave a note")
--  418. Discord & recognition ("verification channel", "parse screenshot", "[huge] shout out to <NP> [for <V-ing>]")
--  425. Ja -> En outgoing chat (Wave 39)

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
	-- Cycle 416: Guild onboarding & voice policy
	{ "Welcome to the guild! Glad to have you with us!", "ギルドへようこそ！参加してくれて嬉しいです！" },
	{ "Check the motd for the Discord link and weekly events", "Discordリンクと毎週のイベントのために本日の告知を確認してください" },
	{ "Voice chat is listen only, no mic required for trial runs", "ボイスチャットは聞き専です、試練周回はマイク不要です" },
	{ "Please sign up in Discord if you want a spot on the raid roster", "もしレイドメンバー表で枠が欲しかったら、Discordで登録してください" },

	-- Cycle 417: Guild bank, roster & roles
	{ "We need one fill healer for tonight, whisper an officer for invite", "今夜補充ヒーラー×1が必要です、招待のためにオフィサーをささやいてください" },
	{ "Guild bank access unlocks after two weeks as a full member", "ギルド銀行アクセスは2週の後で正規メンバーとして解放されます" },
	{ "Feel free to donate spare mats or gold to the guild bank", "気軽にギルド銀行に予備の素材やゴールドを寄付してください" },
	{ "We have a 14 day inactivity policy unless you leave a note", "あなたがメモを残さなかったら、14日の長期未ログイン規定を持っています" },
	{ "Check the guild calendar for our weekend skyshard hunt and housing tour", "私たちの週末スカイシャード探しとハウジングツアーのためにギルドカレンダーを確認してください" },
	{ "Congrats on the promotion to officer, well deserved!", "オフィサーへの昇格おめでとう、当然の成果です！" },

	-- Cycle 418: Discord & recognition
	{ "Remember to submit your parse screenshot in the verification channel", "忘れずに認証チャンネルでDPS測定スクショを提出してください" },
	{ "Shout out to our raid lead for organizing all these teaching runs!", "これらのすべての初心者講習レイドを整理することについて私たちのレイドリーダーに感謝します！" },
	{ "Huge shoutout to the healers for keeping us alive!", "私たちを生き保つことについてヒーラーに心から感謝します！" },
}

for _, c in ipairs(CASES) do
	check(c[1], T.Translate(c[1]), c[2])
end

-- Cycle 425: Ja -> En outgoing chat (Wave 39)
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")
local JA_CASES = {
	{ "ギルドへようこそ！参加してくれて嬉しいです！", "welcome to the guild! glad to have you with us!" },
	{ "ボイスチャットは聞き専OK、試練周回はマイク不要です", "voice chat is listen only, no mic required for trial runs" },
	{ "今夜補充ヒーラーを1名募集、招待はオフィサーまで", "we need one fill healer for tonight, whisper an officer for invite" },
	{ "ギルド銀行アクセスは2週間後に正規メンバーで解放されます", "guild bank access unlocks after two weeks as a full member" },
	{ "余った素材やゴールドをギルド銀行に寄付歓迎です", "feel free to donate spare mats or gold to the guild bank" },
	{ "メモを残さない場合、14日間の長期未ログイン規定があります", "we have a 14 day inactivity policy unless you leave a note" },
	{ "認証チャンネルにDPS測定スクショを提出してください", "submit your parse screenshot in the verification channel" },
	{ "初心者講習レイドを企画してくれたリーダーに感謝！", "shout out to our raid lead for organizing these teaching runs!" },
	{ "みんなを生かし続けてくれたヒーラーに心から感謝します！", "huge shoutout to the healers for keeping us alive!" },
}

for _, c in ipairs(JA_CASES) do
	check(c[1], T.TranslateJaToEn(c[1]), c[2])
end

print(string.format("wave43_eval: %d checks, %d failures", passed, failed))
if failed > 0 then os.exit(1) end
