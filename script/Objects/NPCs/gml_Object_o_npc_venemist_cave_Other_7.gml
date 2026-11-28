event_inherited();

if (sprite_index == s_npc_Venemist_disenchanted_to_after)
{
    scr_npc_change_animation(15970);
    
    with (npc_target)
        npc_sprite = 15970;
}
