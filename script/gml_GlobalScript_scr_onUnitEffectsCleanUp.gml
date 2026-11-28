function scr_onUnitEffectsCleanUp()
{
    if (!is_player(id))
        onUnitEffectsList = __dsDebuggerListDestroy(onUnitEffectsList);
}
