event_inherited();

if (sprite_index == s_vineyardthief_searchingtoidle)
{
    scr_cutscene_stop();
    scr_npc_change_animation(1269);
    scr_dialogue_start("mannshire_vineyard_thief");
    scr_setside(5376);
}
else if (sprite_index == s_vineyardthief_cough)
{
    scr_npc_change_animation(13567, 1, image_xscale);
}
else if (sprite_index == s_vineyardthief_bandagetohealed || sprite_index == s_vineyardthief_burnwoundstohealed)
{
    scr_npc_change_animation(16078, 1, image_xscale);
    scr_states_off(false);
    scr_cutscene_stop();
}
