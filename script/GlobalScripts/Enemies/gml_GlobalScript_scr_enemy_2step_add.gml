function scr_enemy_2step_add(arg0, arg1)
{
    array_insert(enemy_2step_array, 0, arg0, arg1);
    array_pop(enemy_2step_array);
    array_pop(enemy_2step_array);
}
