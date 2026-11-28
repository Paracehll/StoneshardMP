if (scr_npc_lines_black_tablet_is_ritual_stage() && !scr_isSafeLocation() && scr_npc_get_global_info("ritual_active") && !scr_dialogue_complete("blackTabletRitualFailPriest00"))
{
    if (is_visible(id))
    {
        is_ignored_by_enemies = true;
        scr_dialogue_start("crossroad_ritual_fail");
        scr_dialogue_complete("__blacktablet_priestdead_flag", true);
        HP = 2;
        
        with (o_enemy)
        {
            if (target == other.id)
                target = -4;
        }
        
        exit;
    }
    else
    {
        scr_dialogue_complete("__blacktablet_priestdead_flag", true);
        scr_npc_lines_black_tablet_ritual_failure();
    }
    
    if (instance_exists(o_dialogue))
        exit;
}

event_inherited();
