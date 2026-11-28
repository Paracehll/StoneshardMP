function scr_create_one_aoe(arg0, arg1, arg2, arg3, arg4 = false)
{
    with (instance_create_depth(arg2.x, arg2.y, 0, o_skill_aoe_zone))
    {
        owner = arg0;
        shift_angle = arg1;
        main_owner = arg2;
        is_moving = arg3;
        is_start_shift = arg4;
        owner_is_player = is_player(main_owner);
        event_perform(ev_step, ev_step_normal);
        return id;
    }
}
