if (scr_quest_get_progress("questManticore", "questManticore_TakeCradle") == 1)
{
    instance_destroy_enemy_not_execute();
    exit;
}
else if (!scr_dialogue_complete("introVenemist00"))
{
    scr_npc_venimist_start_dialogue();
}
else
{
    with (npc_target)
        npc_sprite = 15970;
}

event_inherited();
