function scr_rerrol_item(arg0)
{
    with (interact_id)
        scr_rerrol_item_simple(arg0);
    
    with (parent)
    {
        scr_actionsLog("useItem", [scr_actionsLogGetName(5376), log_text, scr_actionsLogGetName(id)]);
        sh_diss = 200;
    }
    
    event_user(0);
}
