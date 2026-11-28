function scr_onUnitEffectsListCreate()
{
    var _onUnitEffectsList = __dsDebuggerListCreate();
    ds_list_add(_onUnitEffectsList, __dsDebuggerListCreate());
    ds_list_add(_onUnitEffectsList, __dsDebuggerListCreate());
    ds_list_mark_as_list(_onUnitEffectsList, 0);
    ds_list_mark_as_list(_onUnitEffectsList, 1);
    return _onUnitEffectsList;
}
