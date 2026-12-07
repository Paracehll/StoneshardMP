event_inherited();
scr_guiControllerInteractiveObjectUpdate(5887, -1);
scr_actionsLog("useItem", [scr_actionsLogGetName(5376), log_text, scr_consum_get_name(ds_map_find_value(parent, "idName"))]);

with (o_inv_slot)
{
    image_alpha = 0.25;
    can_pick = false;
}
