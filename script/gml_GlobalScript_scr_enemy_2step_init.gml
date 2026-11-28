function scr_enemy_2step_init()
{
    enemy_2step_number = 7;
    enemy_2step_move_factor = 0.5;
    enemy_2step_threshold = 3;
    enemy_2step_move_value = 0;
    enemy_2step_value = 0;
    enemy_2step_x = 0;
    enemy_2step_y = 0;
    is_enemy_2step = false;
    enemy_2step_array = array_create(enemy_2step_number * 2, 0);
}
