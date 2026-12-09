-- Wave 53 evaluation suite (Live PS5 Cyrodiil Feedback #3):
-- Real-world PS5 Cyrodiil zone chat screenshots (15 images, 39 utterances):
--  1. "<keep/pron> g" -> "大丈夫です" (never "ゴールド")
--  2. "Car fd 2 mins mb" -> Cyrodiil "car=カーマラ基地" (preserving PvE "car=車")
--  3. "My ad on" -> "アドオン", "111k tic @farr" & "Bliss meet me @ east gate" -> "@" as "at"
--  4. "Save the Academy" -> Context.lua "救う" (not "保存する")
--  5. "I got 1201 kills" / "how u check kills" -> contextual noun "キル" (preserving verbal "kills")
--  6. "cause" -> "because", "ain't ever" -> "never", "charge <X> rent", "just folk refuse to play", "theyy fix this ..."
--  7. "all about timing burst windows", "my meteor only took 1% off his health away", "Submitting tickets is the way"
--  8. "Have 2 w8 4 camp reset to switch alliance noobs", "this feels like 1vX in 2016-2019", "never said was. said feels like old days"
--  9. "Exploit demons", "oh lmao raph exploiting", "Send me dawnprism key thanks", "all gas", "Still tho", "Might aswell"
-- 10. "Brother youre cheating xD", "Youre not 1vxing", "Didn't say i was lol", "how tf did my homie get banned just for having the set, yet Raph still doing ts"
-- 11. "whos your hommie witch", "Few Blu headed nik", "Bliss can give u like 2mil worth", "I used it all already and did tht"
-- 12. "Btw theres a fake me", "Ya we blocked em", "I got fans ig", "Over yonder", "Actually yeah prolly will get off"

dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/engine.lua")
local T = LoadEngine()
dofile((debug.getinfo(1, "S").source:match("^@(.*)/") or ".") .. "/../JaToEn.lua")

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

local CYRO_CASES = {
	{ "Farr g", "ファラガット砦は大丈夫です" },
	{ "Nik g", "ニケリ基地は大丈夫です" },
	{ "You g", "あなたは大丈夫です" },
	{ "Car fd 2 mins mb", "カーマラ基地の正門2分、ごめん" },
	{ "My ad on", "私のアドオン" },
	{ "111k tic @farr", "ファラガット砦で111kのAPティック" },
	{ "Bliss meet me @ east gate", "Bliss、東門で会いましょう" },
	{ "Yes Save the Academy :)", "はい、学院を救ってください" },
	{ "Thanks for saving the Academy", "学院を救ってくれてありがとう" },
	{ "I got 1201 kills", "1201キルを獲得しました" },
	{ "how u check kills", "どうやってキルを確認しますか" },
	{ "just charge raph rent cause he ain't ever leaving", "彼が出ていないので、ちょっとraphに家賃を請求してください" },
	{ "just folk refuse to play cause ego will get hurt. theyy fix this the comp grps run the map again", "ただ、プライドが傷つくので、人々は遊ぶのを断ります。彼らはこれを直せば、編成グループはまたマップを支配します" },
	{ "all about timing burst windows", "バーストタイミングを合わせることがすべてです" },
	{ "my meteor only took 1% off his health away", "私のメテオは彼の体力を1%しか削れませんでした" },
	{ "Submitting tickets is the way", "チケットを提出することこそが正解です" },
	{ "and also ur nemesis and victim", "さらに、あなたの宿敵と被害者" },
	{ "Have 2 w8 4 camp reset to switch alliance noobs", "キャンペーンリセットのために同盟を変更するために待たなければなりません、初心者ども" },
	{ "this feels like 1vX in 2016-2019", "これは2016-2019の1対多数のような感じがします" },
	{ "never said was. said feels like old days", "そうだったとは言っていません。昔のような感じがすると言いました" },
	{ "Exploit demons", "バグ悪用の悪魔" },
	{ "oh lmao raph exploiting", "おお、(爆笑)、raphはバグ悪用しています" },
	{ "Send me dawnprism key thanks", "私にドーンプリズムの鍵を送ってください、ありがとう" },
	{ "all gas", "全力全開" },
	{ "Brother youre cheating xD", "兄弟、ずるをしています、(笑)" },
	{ "Youre not 1vxing", "1対多数で戦っていません" },
	{ "Still tho", "それでもね" },
	{ "Didn't say i was lol", "私がそうだったと言いませんでした、(笑)" },
	{ "how tf did my homie get banned just for having the set, yet Raph still doing ts", "一体私の仲間はどうやってセットを持っているだけでBANされましたか、それなのに、Raphはまだこんなことをしています" },
	{ "whos your hommie witch", "witch、あなたの仲間は誰ですか" },
	{ "Few Blu headed nik", "少数のカバナント勢がニケリ基地に向かいました" },
	{ "Bliss can give u like 2mil worth", "Blissはあなたに約200万相当をあげられます" },
	{ "I used it all already and did tht", "もう全部を使って、それをしました" },
	{ "Might aswell", "いっそそうしよう" },
	{ "Btw theres a fake me", "ところで、偽物の私がいます" },
	{ "Ya we blocked em", "うん、彼らをブロックしました" },
	{ "I got fans ig", "ファンができました、たぶん" },
	{ "Over yonder", "あっちの方に" },
	{ "Actually yeah prolly will get off", "実はうん、たぶん、ログアウトします" },
}

T.SetCyrodiilPriority(true)
for _, c in ipairs(CYRO_CASES) do
	local got = T.Translate(c[1])
	check(c[1], got, c[2])
end
T.SetCyrodiilPriority(false)

-- Regression guards (non-Cyrodiil & disambiguation boundaries)
local GUARD_CASES = {
	{ "my car is broken", "私の車は壊れています" },
	{ "I get off work at 6", "6時に仕事を終えます" },
	{ "someone kills the boss", "誰かがボスを倒します" },
	{ "see ya", "またね" },
}
for _, c in ipairs(GUARD_CASES) do
	local got = T.Translate(c[1])
	check("[guard] " .. c[1], got, c[2])
end

-- JaToEn Wave 49 spot-checks
local JA_CASES = {
	{ "ファラガット砦は大丈夫です", "farr g" },
	{ "学院を救ってくれてありがとう", "thanks for saving the academy" },
	{ "チケットを提出することこそが正解です", "submitting tickets is the way" },
	{ "いっそそうしよう", "might as well" },
	{ "全力全開", "all gas" },
	{ "それでもね", "still though" },
}
for _, c in ipairs(JA_CASES) do
	local got = T.TranslateJaToEn(c[1])
	check("[JaToEn] " .. c[1], got, c[2])
end

print(string.format("wave53_live_eval: %d passed, %d failed", passed, failed))
if failed > 0 then os.exit(1) end
