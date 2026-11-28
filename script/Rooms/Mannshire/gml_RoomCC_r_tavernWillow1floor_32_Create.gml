target_tag = "H1";
depth_add = -30;

sprite_init_function = function()
{
    npc_sprite = choose(4792, 14794);
    
    if (npc_sprite == 4792)
        ds_list_add(work_sound_list, 2271);
};
