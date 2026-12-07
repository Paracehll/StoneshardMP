event_inherited();

if (sprite_index == s_npc_Alda_houseexit_L)
{
    sprite_index = s_npc_Alda_houseexitidlebow_L;
}
else if (sprite_index == s_npc_Alda_houseexit_R)
{
    sprite_index = s_npc_Alda_houseexitidlebow_R;
}
else if (sprite_index == s_npc_Alda_disarmtrap)
{
    sprite_index = s_npc_Alda_idle;
    
    with (scr_instance_exists_in_list(5926, o_player.buffs))
        instance_destroy();
    
    instance_destroy(o_followers_Alda_walk_disarm);
    scr_cutscene_stop();
}
else if (sprite_index == s_npc_Alda_houseexitcalm_L)
{
    sprite_index = s_npc_Alda_houseexitcalmidle_L;
}
else if (sprite_index == s_npc_Alda_houseexitcalm_R)
{
    sprite_index = s_npc_Alda_houseexitcalmidle_R;
}
else if (sprite_index == s_npc_Alda_housealert)
{
    sprite_index = s_npc_Alda_housealertbow;
}
else if (sprite_index == s_npc_Alda_housealertcalm)
{
    sprite_index = s_npc_Alda_housealertcalmidle;
}

spr = sprite_index;
