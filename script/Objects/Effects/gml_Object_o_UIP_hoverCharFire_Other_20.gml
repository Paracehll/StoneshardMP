event_inherited();
var _fbTitle = ["", "Урон Отдачи", "Backfire Damage", "失误伤害", "Fehlschlagschaden", "Daño de contrahechizos", "Dégâts de Retour de flamme", "Danni di Ritorsione", "Dano de Retrofeitiço", "Obrażenia rykoszetu", "Geri Tepme Hasarı", "反動ダメージ", "역효과 피해"];
var _fbDesc = ["", "Количество ~r~Урона~/~, которое вы получите от отдачи, составляет ~r~$~/~~r~%~/~ от стоимости заклинания.\n Ваш ~r~Шанс Отдачи~/~ составляет ~r~$~/~~r~%~/~.", "The amount of ~r~Damage~/~ you will take from a backfire is ~r~$~/~~r~%~/~ of the cost of the spell.\n Your backfire chance is ~r~$~/~~r~%~/~.", "失误时你受到的~r~伤害~/~为法术消耗的 ~r~$~/~~r~%~/~。\n 你的~r~失误几率~/~为 ~r~$~/~~r~%~/~。", "Der ~r~Schaden~/~, den du durch einen Fehlschlag erleidest, beträgt ~r~$~/~~r~%~/~ der Zauberkosten.\n Deine ~r~Fehlschlagchance~/~ beträgt ~r~$~/~~r~%~/~.", "El ~r~Daño~/~ que recibirás por un contrahechizo es el ~r~$~/~~r~%~/~ del coste del hechizo.\n Tu ~r~Probabilidad de contrahechizo~/~ es del ~r~$~/~~r~%~/~.", "La quantité de ~r~Dégâts~/~ que vous subirez d'un retour de flamme est de ~r~$~/~~r~%~/~ du coût du sort.\n Vos ~r~Chances de Retour de flamme~/~ sont de ~r~$~/~~r~%~/~.", "La quantità di ~r~Danni~/~ che subirai da una ritorsione è il ~r~$~/~~r~%~/~ del costo dell'incantesimo.\n La tua ~r~Prob. di Ritorsione~/~ è del ~r~$~/~~r~%~/~.", "O ~r~Dano~/~ que você sofrerá de um retrofeitiço é ~r~$~/~~r~%~/~ do custo da magia.\n Sua ~r~Chance de Retrofeitiço~/~ é de ~r~$~/~~r~%~/~.", "Ilość ~r~Obrażeń~/~, które otrzymasz od rykoszetu, wynosi ~r~$~/~~r~%~/~ kosztu zaklęcia.\n Twoja ~r~Szansa na rykoszet~/~ wynosi ~r~$~/~~r~%~/~.", "Bir geri tepmeden alacağın ~r~Hasar~/~ miktarı, büyünün maliyetinin ~r~$~/~~r~%~/~ kadarıdır.\n ~r~Yanlış Uygulama Şansın~/~ ~r~$~/~~r~%~/~.", "反動で受ける~r~ダメージ~/~は呪文コストの ~r~$~/~~r~%~/~ です。\n あなたの~r~反動確率~/~は ~r~$~/~~r~%~/~ です。", "역효과로 받는 ~r~피해~/~는 주문 소모값의 ~r~$~/~~r~%~/~입니다.\n 당신의 ~r~역효과 발생률~/~은 ~r~$~/~~r~%~/~입니다."];

with (owner)
{
    var _Backfire_damage = Backfire_Damage;
    other.titlePartLeft = _fbTitle[clamp(global.language, 1, 12)] + scr_actionsLogGetSpace();
    other.titlePartRight = string(_Backfire_damage) + "%";
    other.titleColor = (_Backfire_damage <= 50) ? 16777215 : make_colour_rgb(158, 27, 49);
    other.description = _fbDesc[clamp(global.language, 1, 12)];
    other.description = scr_colorTextStringPlaceholdersReplace(other.description, [_Backfire_damage, Miscast_Chance]);
}

titleHeight = scr_stringGetHeight(titlePartLeft + titlePartRight, global.f_digits, textScale);
scr_colorTextCreate(descriptionTextMap, description, make_colour_rgb(157, 154, 154), minWidth, textScale);
descriptionHeight = ds_map_find_value(descriptionTextMap, "height");
contentWidth = minWidth;
contentHeight = titleHeight + lineHeight + descriptionHeight;
