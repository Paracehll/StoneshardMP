event_inherited();
var _uiparr0 = ["", "Золото и циан", "Gold & Cyan", "金色和青色", "Gold & Cyan", "Oro y cian", "Or et cyan", "Oro e ciano", "Ouro e ciano", "Złoty i cyjan", "Altın ve Camgöbeği", "金&シアン", "금색 & 청록색"];
var _uiparr1 = ["", "Циан и пурпур", "Cyan & Purple", "青色和紫色", "Cyan & Violett", "Cian y púrpura", "Cyan et violet", "Ciano e viola", "Ciano e roxo", "Cyjan i fiolet", "Camgöbeği ve Mor", "シアン&紫", "청록색 & 보라색"];
ds_list_add(optionsNamesList, _uiparr0[clamp(global.language, 1, 12)], _uiparr1[clamp(global.language, 1, 12)]);
ds_list_add(optionsValuesList, 0, 1);
optionIndex = ds_list_find_index(optionsValuesList, global.colorbar);

if (optionIndex == -1)
{
    optionIndex = 0;
    global.colorbar = ds_list_find_value(optionsValuesList, 0);
}
