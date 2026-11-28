target_tag = "H1";
is_teleport = true;
start_y = y - 26;
instantly = true;
idle_state = false;
depth_add = -10;

sprite_init_function = function()
{
    npc_sprite = choose(5156, 13237);
    
    if (npc_sprite == 5156)
        ds_list_add(work_sound_list, 168);
};
