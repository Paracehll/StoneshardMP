function scr_settlementSituationGetModifier(arg0, arg1, arg2 = 0)
{
    var _modifiersArray = scr_settlementSituationGetModifiers(arg0);
    var _modifierIndex = scr_array_get_index(_modifiersArray, arg1);
    return (_modifierIndex == -1) ? arg2 : _modifiersArray[_modifierIndex + 1];
}
