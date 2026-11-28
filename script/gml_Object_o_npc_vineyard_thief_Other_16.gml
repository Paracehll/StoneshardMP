if (scr_quest_get_active("VineryThief") && (!scr_dialogue_complete("vineryThiefFight00") || instance_exists(o_dialogue)))
{
    if (is_player(last_attacker) || instance_is(last_attacker, object_index) || !instance_is(last_attacker, 3804))
    {
        HP = max(HP, 2);
        exit;
    }
}

event_inherited();

with (o_dialogue)
{
    if (scr_dialogue_get_root_name() == "mannshire_vineyard_thief_wounded")
    {
        scr_cutscene_stop();
        scr_close_dialog();
    }
}
