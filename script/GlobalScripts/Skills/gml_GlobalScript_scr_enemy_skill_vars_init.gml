function scr_enemy_skill_vars_init()
{
    skill_move_coords = -4;
    skill_sweep_coords = [0, 0];
    skill_regroup_coords = [0, 0];
    skill_peacemaker_coords = [0, 0];
    skill_murkwalk_to_target = false;
    skill_murkwalk_turn_used = false;
    skill_summon_x = -1;
    skill_summon_y = -1;
    skill_summon_x2 = -1;
    skill_summon_y2 = -1;
    point_x = -1;
    point_y = -1;
}

function scr_enemy_AI_skill_state_reset()
{
    skill_summon_x_prev = -1;
    skill_summon_y_prev = -1;
    skill_summon_x2_prev = -1;
    skill_summon_y2_prev = -1;
    skill_sweep_coords[0] = -1;
    skill_sweep_coords[1] = -1;
    skill_regroup_coords[0] = -1;
    skill_regroup_coords[1] = -1;
    skill_peacemaker_coords[0] = -1;
    skill_peacemaker_coords[1] = -1;
}

function scr_enemy_AI_skill_state_save()
{
    skill_summon_x_prev = skill_summon_x;
    skill_summon_y_prev = skill_summon_y;
    skill_summon_x2_prev = skill_summon_x2;
    skill_summon_y2_prev = skill_summon_y2;
}

function scr_enemy_AI_skill_state_load()
{
    skill_summon_x = skill_summon_x_prev;
    skill_summon_y = skill_summon_y_prev;
    skill_summon_x2 = skill_summon_x2_prev;
    skill_summon_y2 = skill_summon_y2_prev;
}
