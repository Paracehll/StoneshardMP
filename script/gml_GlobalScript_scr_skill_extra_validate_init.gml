function scr_skill_extra_validate_init()
{
    global.skill_extra_validate_map = __dsDebuggerMapCreate();
    global.skill_extra_validate_synon = __dsDebuggerMapCreate();
    scr_skill_validate_synon("AVOID_TILEMARKS", scr_skillval_avoid_tilemarks);
    scr_skill_validate_synon("DASH", scr_skillval_dash);
}

function scr_skill_validate_synon(arg0, arg1)
{
    ds_map_set(global.skill_extra_validate_synon, arg0, arg1);
}
