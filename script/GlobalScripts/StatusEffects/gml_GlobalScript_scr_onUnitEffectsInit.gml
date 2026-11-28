function scr_onUnitEffectsInit()
{
    if (is_player(id))
    {
        onUnitEffectsList = global.onPlayerEffectsList;
        onUnitEffectsExist = false;
        onUnitEffectsExistValidate = true;
    }
    else
    {
        onUnitEffectsList = scr_onUnitEffectsListCreate();
        onUnitEffectsExist = false;
        onUnitEffectsExistValidate = false;
    }
}
