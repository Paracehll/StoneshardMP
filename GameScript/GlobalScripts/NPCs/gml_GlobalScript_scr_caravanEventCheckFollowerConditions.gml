function scr_caravanEventCheckFollowerConditions(arg0, arg1)
{
    if (!scr_caravanFollowerExists(arg0))
        return false;
    
    switch (arg0)
    {
        case "o_npc_darrel_caravan":
            if (scr_caravanFollowerEventDarrelFodderCheckActive() && !scr_caravanFollowerEventDarrelFodderCheckComplete())
                return false;
            
            if (arg1 != "darrel_chapel" && scr_npc_lines_caravan_check_location_nearby("Abbey"))
                return false;
            
            break;
        
        case "o_npc_leif_caravan":
            if (scr_caravanFollowerEventLeifGambleCheckActive() && !scr_caravanFollowerEventLeifGambleCheckComplete())
                return false;
            
            if (scr_caravanFollowerPerksGetValue("Foray", "exploring_time") > 0)
                return false;
            
            return true;
        
        case "o_npc_alda_caravan":
            if (scr_caravanFollowerEventAldaHuntCheckActive() && !scr_caravanFollowerEventAldaHuntCheckComplete())
                return false;
            
            if (scr_caravanFollowerPerksGetValue("Reconnaisance", "exploring_time") > 0)
                return false;
            
            return true;
        
        default:
            return false;
    }
    
    return true;
}
