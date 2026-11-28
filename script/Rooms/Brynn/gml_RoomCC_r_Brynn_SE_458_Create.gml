if (!scr_dialogue_complete("drunkardGuinnelHouse00a"))
{
    ds_list_add(work_sound_list, 95);
    npc_sprite = 12617;
}
else
{
    npc_sprite = 14283;
    ds_list_add(work_sound_list, 173, 2407, 2547);
}
