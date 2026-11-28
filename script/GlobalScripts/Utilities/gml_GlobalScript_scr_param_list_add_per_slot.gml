function scr_param_list_add_per_slot(arg0, arg1, arg2, arg3, arg4)
{
    var _megalomaniaQuarter = global.magalomania_value / 4;
    scr_param_list_add(arg0, scr_hoversGetAttributeValueString(arg0, ((arg1 + arg2 + arg3 + arg4) / 4) + global.magalomania_value, false), 16777215, [ds_map_find_value(global.attribute, "Head"), scr_hoversGetAttributeValueString(arg0, arg1 + _megalomaniaQuarter, false), ds_map_find_value(global.attribute, "Torso"), scr_hoversGetAttributeValueString(arg0, arg2 + _megalomaniaQuarter, false), ds_map_find_value(global.attribute, "Hands"), scr_hoversGetAttributeValueString(arg0, arg3 + _megalomaniaQuarter, false), ds_map_find_value(global.attribute, "Legs"), scr_hoversGetAttributeValueString(arg0, arg4 + _megalomaniaQuarter, false)]);
}
