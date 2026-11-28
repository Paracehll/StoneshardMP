function scr_FSM_vars_init()
{
    fsm_idle_point = new ctr_enemy_point_patrol(id);
    fsm_idle_dist = 6;
    fsm_search_duration = 0;
    fsm_player_last_x = -4;
    fsm_player_last_y = -4;
    fsm_alarm_point = new ctr_enemy_point_patrol(id);
    fsm_alarm_duration = 0;
    fsm_idle_from_flee_time = 0;
    fsm_damage_taken = false;
    fsm_attack_duration = 0;
    fsm_ally_attacker = -4;
}

global.ctx_fsm = 
{
    target_previous: -4,
    player: -4,
    player_exists: false,
    is_animal: false,
    is_prey_animal: false,
    is_no_prey_animal: false,
    is_npc: false,
    is_prey_npc: false,
    is_prey: false
};
