event_inherited();
scr_consum_atr(342);
use_text = ds_list_find_value(global.context_menu, 10);
log_text = scr_actionsLogGetAction("drink");
ds_map_set(data, "quality", UnknownEnum.Value_7);
ds_map_set(data, "Colour", make_colour_rgb(229, 193, 85));

if (object_is_ancestor(object_index, o_inv_slot_parent))
    alarm[11] = shineDelay;

drop_gui_sound = 459;
pickup_sound = 228;

enum UnknownEnum
{
    Value_7 = 7
}
