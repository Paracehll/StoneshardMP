event_inherited();

if (sprite_index == s_npc_SpecialDrunkard01_fallasleep)
{
    scr_npc_change_animation(14283);
}
else if (sprite_index == s_npc_SpecialDrunkard01_sleep_loop)
{
    if (!scr_instance_exists_in_list(5925))
    {
        var _sleep_indicator = scr_effect_create(5925, -1, id, id, 1, false);
        
        with (target_array[0])
        {
            __dsDebuggerListClear(work_sound_list);
            ds_list_add(work_sound_list, 173, 2407, 2547);
        }
    }
}
else
{
    with (scr_instance_exists_in_list(5925))
        instance_destroy();
}
