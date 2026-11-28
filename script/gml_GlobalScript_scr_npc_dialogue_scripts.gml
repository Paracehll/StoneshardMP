function scr_player_check_race(arg0)
{
    if (scr_atr("raceKey") == arg0)
        return true;
}

function scr_player_uncheck_race(arg0)
{
    if (scr_atr("raceKey") != arg0)
        return true;
}

function scr_player_check_name(arg0)
{
    if (scr_atr("nameKey") == arg0)
        return true;
}

function scr_player_uncheck_name(arg0)
{
    if (scr_atr("nameKey") != arg0)
        return true;
}

function scr_npc_skip_answer(arg0)
{
    with (owner)
        ds_map_replace(questions_close_map, arg0, true);
}

function scr_npc_can_study(arg0)
{
    if (!instance_exists(arg0))
        return false;
    
    for (var i = 0; i < array_length(arg0.skill_branch_array); i++)
    {
        if (scr_skill_branch_can_study(arg0.skill_branch_array[i]))
            return true;
    }
    
    return false;
}

function scr_npc_can_study_branch(arg0)
{
    if (!scr_npc_check_gold(250))
        return false;
    
    var _tier = -4;
    
    switch (arg0)
    {
        case "learn_mace_t1":
            _tier = global.maces_tier1;
            break;
        
        case "learn_sword_t1":
            _tier = global.swords_tier1;
            break;
        
        case "learn_axe_t1":
            _tier = global.axes_tier1;
            break;
        
        case "learn_dagger_t1":
            _tier = global.daggers_tier1;
            break;
        
        case "learn_ranged_t1":
            _tier = global.bows_tier1;
            break;
        
        case "learn_spear_t1":
            _tier = global.polearms_tier1;
            break;
        
        case "learn_2hsword_t1":
            _tier = global.swords2h_tier1;
            break;
        
        case "learn_2haxe_t1":
            _tier = global.greataxes_tier1;
            break;
        
        case "learn_2hmace_t1":
            _tier = global.greatmaces_tier1;
            break;
        
        case "learn_shield_t1":
            _tier = global.shields_tier1;
            break;
        
        case "learn_staff_t1":
            _tier = global.staves_tier1;
            break;
        
        case "learn_athletics_t1":
            _tier = global.athletics_tier1;
            break;
        
        case "learn_combat_t1":
            _tier = global.combat_tier1;
            break;
        
        case "learn_dual_t1":
            _tier = global.dualwield_tier1;
            break;
        
        case "learn_pyro_t1":
            _tier = global.pyromancy_tier1;
            break;
        
        case "learn_geo_t1":
            _tier = global.geomancy_tier1;
            break;
    }
    
    if (_tier != -4)
        return scr_skill_branch_can_study(_tier);
}

function scr_npc_check_gold(arg0)
{
    if (o_player.gold >= arg0)
        return true;
}

function scr_npc_uncheck_gold(arg0)
{
    if (o_player.gold < arg0)
        return true;
}
