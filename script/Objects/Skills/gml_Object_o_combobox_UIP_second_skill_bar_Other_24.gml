event_inherited();
var _uiparr0 = ["", "Полная", "Full", "完整", "Voll", "Completa", "Complète", "Completa", "Completa", "Pełny", "Tam", "フル", "전체"];
var _uiparr1 = ["", "Частичная", "Partial", "部分", "Teilweise", "Parcial", "Partielle", "Parziale", "Parcial", "Częściowy", "Kısmi", "一部", "부분"];
var _uiparr2 = ["", "Убрана", "Removed", "移除", "Entfernt", "Eliminada", "Retirée", "Rimossa", "Removida", "Usunięty", "Kaldırıldı", "削除", "제거"];
ds_list_add(optionsNamesList, _uiparr0[clamp(global.language, 1, 12)], _uiparr1[clamp(global.language, 1, 12)], _uiparr2[clamp(global.language, 1, 12)]);
ds_list_add(optionsValuesList, 0, 1, 2);
optionIndex = ds_list_find_index(optionsValuesList, global.secondSkillBar);

if (optionIndex == -1)
{
    optionIndex = 0;
    global.secondSkillBar = ds_list_find_value(optionsValuesList, 0);
}
