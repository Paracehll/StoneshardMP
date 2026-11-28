if (sprite_index == s_npc_Giselbert_cellaropen)
{
    scr_npc_change_animation(6305, 1, -1);
    scr_npc_lines_brynn_hunt_trapdoor_check();
    scr_cutscene_stop();
}
else if (sprite_index == s_npc_Giselbert_cellartalkstart)
{
    scr_dialogue_start("brynn_hunt_enter");
    scr_npc_change_animation(14816);
    scr_cutscene_stop();
}
else if (sprite_index == s_npc_Giselbert_cellartalkend)
{
    instance_destroy_enemy_not_execute();
    scr_cutscene_stop();
    exit;
}

event_inherited();
