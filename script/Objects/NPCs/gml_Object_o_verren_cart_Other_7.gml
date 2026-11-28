event_inherited();

if (sprite_index == s_VerrenNPC_arrivalBrynn)
{
    with (o_cutscene_controller)
        event_user(1);
    
    scr_npc_change_animation(14028);
    scr_dialogue_start();
}
