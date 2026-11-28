event_inherited();

if (scr_npc_get_global_info("start_dialogue"))
{
    with (o_dialogue)
        instance_destroy();
    
    scr_dialogue_start();
}
