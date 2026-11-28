event_inherited();

if (sprite_index == s_LeifMerc01_counting)
{
    scr_cutscene_stop();
    scr_npc_change_animation(4080);
    
    with (o_npc_leif_merc02)
        scr_npc_change_animation(13284);
}
