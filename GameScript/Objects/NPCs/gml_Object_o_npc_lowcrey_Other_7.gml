event_inherited();

if (sprite_index == s_npc_enchanter_openbasement)
{
    scr_npc_change_animation(13623);
    
    with (o_cutscene_controller)
        event_user(1);
}
