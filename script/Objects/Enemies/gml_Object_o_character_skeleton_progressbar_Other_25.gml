switch (guiInteractiveState)
{
    case 0:
        enter = true;
        hoverID = scr_hoverCreate(id, id, 2505, [2, 1, 5, -6]);
        break;
    
    case 1:
        enter = false;
        hoverID = scr_hoverDestroy(hoverID);
        break;
    
    case 5:
        if (instance_exists(o_player) && ds_list_empty(o_player.lock_items))
            scr_create_context_menu("Bandage", "Salve", "Splint", "Operation", "Use_Leeches", "Use_Fleawort", "DevInjuryAdd", "DevInjurySub", "DevBleed");
        
        break;
}
