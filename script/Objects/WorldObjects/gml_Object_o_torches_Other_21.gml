switch (sprite_index_next)
{
    case 16426:
        event_user(14);
        event_user(15);
        break;
    
    case 15051:
        event_user(12);
        event_user(14);
        break;
    
    case 12289:
        event_user(12);
        event_user(13);
        break;
}

sprite_index_next = -1;

if (actions_log_next != "N/A")
{
    scr_actionsLog(actions_log_next, [scr_actionsLogGetName(5376), scr_actionsLogGetName(id)]);
    actions_log_next = "N/A";
}

if (skip_turn_next)
{
    scr_allturn();
    skip_turn_next = false;
}
