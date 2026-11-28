scr_actionsLog("useItem", [scr_actionsLogGetName(5376), log_text, scr_actionsLogGetName(id)]);
scr_item_destroy(id, false);

with (scr_inventory_add_item(4812, 4748))
{
    if (!forced_drop)
    {
        event_perform(ev_alarm, 0);
        xx = other.xx;
        yy = other.yy;
    }
}
