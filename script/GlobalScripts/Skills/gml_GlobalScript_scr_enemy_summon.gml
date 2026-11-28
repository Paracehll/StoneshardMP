function scr_enemy_summon(arg0, arg1, arg2 = 3995, arg3 = 8311, arg4 = id, arg5 = 1, arg6 = false, arg7 = true)
{
    with (instance_create_depth(arg0, arg1, 0, o_enemy_birth))
    {
        owner = arg4;
        creating_unit = arg2;
        sprite_index = arg3;
        skip_turn = arg7;
        
        if (arg6)
            scr_set_lt();
        
        image_speed = 1;
        is_check = false;
        scr_setside(5376);
        gain_xp_k = arg5;
        return id;
    }
}
