with (owner)
{
    if (visible)
        scr_actionsLog("useItem", [scr_actionsLogGetName(id), other.log_text, scr_actionsLogGetName(other.id)]);
}

if (!is_persistent)
{
    charge--;
    
    if (charge <= 0)
        instance_destroy();
}
