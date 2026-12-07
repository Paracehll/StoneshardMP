function scr_unit_skill_debug(arg0)
{
    global.__skill_debug_aoe_zone = arg0;
    global.__skill_debug_unit_skill_count = arg0;
    global.__skill_debug_unit_stats_del = arg0;
    global.__skill_debug_enable = arg0;
}

function scr_unit_priority_target_debug(arg0)
{
    global.__unit_debug_priority_target = arg0;
}

global.__skill_debug_aoe_zone = false;
global.__skill_debug_unit_skill_count = false;
global.__skill_debug_unit_stats_del = false;
global.__skill_debug_enable = false;
global.__unit_debug_priority_target = false;
