if (instance_exists(o_dialogue))
    exit;

with (target)
{
    if (!scr_instance_exists_in_list(5921))
        scr_dialogue_start("npc_prisoner_teleport");
}
