function scr_item_set_stollen(arg0 = false)
{
    if (!ds_exists(data, ds_type_map))
        exit;
    
    var _hasOwner = scr_inv_atr("HasOwner");
    
    if (_hasOwner == UnknownEnum.Value_1 || (_hasOwner == UnknownEnum.Value_2 && instance_exists(o_container)))
    {
        if (instance_exists(o_container) && !o_container.hasOwner && _hasOwner == UnknownEnum.Value_1)
        {
            scr_inv_atr_set("HasOwner", UnknownEnum.Value_0);
            exit;
        }
        
        scr_inv_atr_set("HasOwner", UnknownEnum.Value_2);
        scr_characterStatsUpdateAdd("itemsStolen", 1);
        
        if (__is_undefined(scr_inv_atr("Town")))
            scr_inv_atr_set("Town", scr_globaltile_get("Location"));
        
        if (arg0)
        {
            var _npc = scr_instance_nearest_npc_smart();
            
            if (_npc)
            {
                var _item = id;
                
                with (_npc)
                {
                    var _px = o_player.x div 26;
                    var _py = o_player.y div 26;
                    
                    if (scr_enemy_line_of_sight(id, _px, _py, los_flags))
                    {
                        with (scr_dialogue_start("npc_spot_steal_loot"))
                            item = _item;
                    }
                }
            }
        }
        else
        {
            scr_npc_catch_stealer();
        }
        
        var _stolen_days = max(1, round(base_price / 25));
        ds_map_replace(data, "Stolen_Days", _stolen_days);
        ds_map_replace(data, "Stolen_Days_Timestamp", scr_timeGetTimestamp());
    }
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2
}
