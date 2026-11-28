function scr_add_to_enemy_list(arg0, arg1 = undefined)
{
    if (__is_undefined(arg1))
        arg1 = combat_array;
    
    if (array_indexof(arg1, arg0) != -1)
        exit;
    
    array_push(arg1, arg0);
}
