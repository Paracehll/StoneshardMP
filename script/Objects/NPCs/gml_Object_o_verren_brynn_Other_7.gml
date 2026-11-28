event_inherited();

if (!global.npc_animation_mode)
{
    if (sprite_index == s_VerrenNPC_door_01)
    {
        scr_npc_change_animation(2514);
        
        with (o_cutscene_controller)
            event_user(1);
    }
    
    if (sprite_index == s_VerrenNPC_door_03)
    {
        scr_npc_change_animation(16357);
        
        with (o_cutscene_controller)
            event_user(1);
    }
    
    if (sprite_index == s_VerrenNPC_door_05)
    {
        scr_npc_change_animation(4656);
        scr_setside(5376);
        
        with (o_cutscene_controller)
            event_user(1);
        
        with (154253)
        {
            is_lock = false;
            is_crime_door = false;
        }
    }
}
