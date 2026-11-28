event_inherited();
var _fbTitle = ["", "Сила блока", "Block Power", "格挡力量", "Blockkraft", "Poder de bloqueo", "Puissance de Blocage", "Capacità di Blocco", "Capacidade de Bloqueio", "Siła bloku", "Blok Gücü", "ブロック力", "방어 수치"];
var _fbDesc = ["", "Количество ~r~Урона~/~, которое вы можете заблокировать при успешном ~lg~Шансе блока~/~ (~w~$~/~).\n ~w~$~/~ ~w~Силы блока~/~ восстановится в начале следующего хода.", "The amount of ~r~Damage~/~ you can block with a successful ~lg~Block Chance~/~ (~w~$~/~).\n ~w~$~/~ ~w~Block Power~/~ will be restored at the start of the next turn.", "成功触发~lg~格挡几率~/~时可格挡的~r~伤害~/~量 (~w~$~/~)。\n 下回合开始时将恢复 ~w~$~/~ 点~w~格挡力量~/~。", "Die Menge an ~r~Schaden~/~, die du bei erfolgreicher ~lg~Blockchance~/~ blocken kannst (~w~$~/~).\n ~w~$~/~ ~w~Blockkraft~/~ wird zu Beginn des nächsten Zuges wiederhergestellt.", "La cantidad de ~r~Daño~/~ que puedes bloquear con una ~lg~Probabilidad de bloqueo~/~ exitosa (~w~$~/~).\n Se restaurará ~w~$~/~ de ~w~Poder de bloqueo~/~ al inicio del próximo turno.", "La quantité de ~r~Dégâts~/~ que vous pouvez bloquer avec une ~lg~Chance de blocage~/~ réussie (~w~$~/~).\n ~w~$~/~ de ~w~Puissance de Blocage~/~ sera restaurée au début du prochain tour.", "La quantità di ~r~Danni~/~ che puoi bloccare con un ~lg~Probabilità di blocco~/~ riuscito (~w~$~/~).\n ~w~$~/~ di ~w~Capacità di Blocco~/~ verrà ripristinata all'inizio del prossimo turno.", "A quantidade de ~r~Dano~/~ que você pode bloquear com uma ~lg~Chance de Bloqueio~/~ bem-sucedida (~w~$~/~).\n ~w~$~/~ de ~w~Capacidade de Bloqueio~/~ será restaurada no início do próximo turno.", "Ilość ~r~Obrażeń~/~, którą możesz zablokować przy udanej ~lg~Szansie bloku~/~ (~w~$~/~).\n ~w~$~/~ ~w~Siły bloku~/~ zostanie przywrócone na początku następnej tury.", "Başarılı bir ~lg~Blok Şansı~/~ ile bloklayabileceğin ~r~Hasar~/~ miktarı (~w~$~/~).\n Sonraki turun başında ~w~$~/~ ~w~Blok Gücü~/~ geri kazanılacak.", "~lg~ブロック率~/~成功時にブロックできる~r~ダメージ~/~量 (~w~$~/~)。\n 次のターン開始時に ~w~$~/~ の~w~ブロック力~/~が回復します。", "~lg~방어 확률~/~ 성공 시 막을 수 있는 ~r~피해~/~량입니다 (~w~$~/~).\n 다음 턴 시작 시 ~w~$~/~ 의 ~w~방어 수치~/~가 회복됩니다."];

with (owner)
{
    var _Block_PowerMax = Block_PowerMax;
    var _Block_Power = Block_Power;
    var _Precent_Block_Power = math_round((_Block_Power / _Block_PowerMax) * 100);
    
    if (_Precent_Block_Power < 0)
        _Precent_Block_Power = 0;
    
    var _turns = math_round((Block_Recovery * _Block_PowerMax) / 100);
    var _PRR = string(PRR) + "%";
    other.titlePartLeft = _fbTitle[clamp(global.language, 1, 12)] + scr_actionsLogGetSpace();
    other.titlePartRight = string(_Precent_Block_Power) + "%";
    other.titleColor = (_Precent_Block_Power >= 50) ? 16777215 : make_colour_rgb(158, 27, 49);
    other.description = _fbDesc[clamp(global.language, 1, 12)];
    other.description = scr_colorTextStringPlaceholdersReplace(other.description, [_PRR, _turns]);
}

titleHeight = scr_stringGetHeight(titlePartLeft + titlePartRight, global.f_digits, textScale);
scr_colorTextCreate(descriptionTextMap, description, make_colour_rgb(157, 154, 154), minWidth, textScale);
descriptionHeight = ds_map_find_value(descriptionTextMap, "height");
contentWidth = minWidth;
contentHeight = titleHeight + lineHeight + descriptionHeight;
