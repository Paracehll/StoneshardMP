target_tag = "S1";
idle_state = false;
is_teleport = true;
start_y = y - 26;
instantly = true;
is_rest = true;

sprite_init_function = function()
{
    npc_sprite = choose(5527, 8444);
    
    if (npc_sprite == 5527)
        ds_list_add(work_sound_list, 49);
    else
        ds_list_add(work_sound_list, 89);
    
    set_sound_distance = 10;
};
