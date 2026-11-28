function scr_rerrol_item_simple(arg0)
{
    var name = ds_map_find_value_ext(data, "idName", "N/A");
    var dur = ds_map_find_value_ext(data, "Duration", -4);
    var max_dur = ds_map_find_value_ext(data, "MaxDuration", -4);
    var _is_quest = ds_map_find_value_ext(data, "is_quest_item", -4);
    var _has_owner = ds_map_find_value_ext(data, "HasOwner", -4);
    var _town = ds_map_find_value_ext(data, "Town", "N/A");
    var _stolen_days = ds_map_find_value_ext(data, "Stolen_Days", -4);
    var _stolen_days_stamp = ds_map_find_value_ext(data, "Stolen_Days_Timestamp", -4);
    var _visor_is_up = i_index_shift;
    var _bolt = scr_inv_atr("bolt");
    
    if (_visor_is_up)
        scr_item_helm_toggle_visor(id, false);
    
    data = __dsDebuggerMapDestroy(data);
    data = __dsDebuggerMapCreate();
    __dsDebuggerListClear(category);
    scr_inventory_get_weapon_number(name);
    determined_quality = arg0;
    is_new = true;
    event_user(0);
    ds_map_replace(data, "MaxDuration", max_dur);
    ds_map_replace(data, "Duration", dur);
    
    if (_is_quest != -4)
        ds_map_replace(data, "is_quest_item", _is_quest);
    
    if (_has_owner != -4)
        scr_item_crime_transfer(_has_owner, _town, _stolen_days, _stolen_days_stamp);
    
    if (!__is_undefined(_bolt))
        ds_map_replace(data, "bolt", _bolt);
    
    event_user(7);
    identified = true;
    ds_map_replace(data, "identified", identified);
    sh_diss = 200;
    
    if (_visor_is_up)
        scr_item_helm_toggle_visor(id, false);
}
