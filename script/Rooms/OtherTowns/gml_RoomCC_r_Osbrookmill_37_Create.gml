target_tag = "S1";

sprite_init_function = function()
{
    npc_sprite = choose(7648, 14125);
    
    if (npc_sprite == 7648)
        ds_list_add(work_sound_list, 287);
    else
        ds_list_add(work_sound_list, 588);
};
