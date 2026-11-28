event_inherited();

if (is_full_destroy)
{
    if (roomEntityPresetTag != "Coop_Chickens")
        scr_delete_npc("any");
    
    if (instance_number(object_index) == 1)
    {
        with (o_verren_brynn)
        {
            if (target == 2746)
            {
                var _target = scr_npc_choose_target([9468, 1266, 3574]);
                target_array = [_target, _target, _target, _target];
                move_target = target_array[time_period];
            }
        }
    }
}
