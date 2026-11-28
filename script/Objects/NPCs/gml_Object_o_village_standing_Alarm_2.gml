event_inherited();
target = work;

if (scr_npc_get_global_info("is_quest"))
{
    if (global.floor_counter == 0 && state != "move_to_exit")
        scr_invis_enable_npc(false);
    
    step = 1;
}
