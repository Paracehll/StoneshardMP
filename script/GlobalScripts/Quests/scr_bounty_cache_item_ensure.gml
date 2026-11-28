function scr_bounty_cache_item_ensure()
{
    var _item = argument[0];
    
    if (!instance_exists(_item) || !variable_instance_exists(_item, "data") || !is_numeric(_item.data) || !ds_exists(_item.data, ds_type_map))
        return false;
    
    var _set_level = argument_count > 1;
    var _level = _set_level ? argument[1] : ds_map_find_value_ext(_item.data, "bounty_cache_level", 1);
    _level = clamp(round(_level), 1, 6);
    var _price_fn = asset_get_index("scr_bounty_cache_get_price");
    var _stored_price = ds_map_find_value_ext(_item.data, "bounty_cache_price", -1);
    
    if (_set_level || _stored_price <= 0)
        _stored_price = (_price_fn == -1) ? 1000 : script_execute(_price_fn, _level);
    
    var _names_cn = ["一级随机宝箱", "二级随机宝箱", "三级随机宝箱", "四级随机宝箱", "五级随机宝箱", "文物随机宝箱"];
    var _names_en = ["Tier I Random Cache", "Tier II Random Cache", "Tier III Random Cache", "Tier IV Random Cache", "Tier V Random Cache", "Artifact Random Cache"];
    var _colours = [make_colour_rgb(200, 200, 200), make_colour_rgb(89, 219, 76), make_colour_rgb(76, 127, 255), make_colour_rgb(190, 105, 255), make_colour_rgb(229, 193, 85), make_colour_rgb(92, 225, 220)];
    ds_map_set(_item.data, "idName", "bounty_cache");
    ds_map_set(_item.data, "bounty_cache_level", _level);
    ds_map_set(_item.data, "bounty_cache_price", _stored_price);
    ds_map_set(_item.data, "Colour", _colours[_level - 1]);
    ds_map_set(_item.data, "identified", true);
    var _loot_object = asset_get_index("o_loot_bounty_cache");
    
    with (_item)
    {
        idName = "bounty_cache";
        name = (global.language == 3) ? _names_cn[_level - 1] : _names_en[_level - 1];
        base_price = _stored_price;
        price = base_price;
        can_stack = false;
        charge = 0;
        delete_after_use = false;
        can_equip = false;
        additional_category = "BountyCache";
        
        if (object_index == _loot_object)
        {
            sprite_index = asset_get_index("s_loot_bounty_cache_lv" + string(_level));
            image_index = 0;
        }
        else
        {
            s_index = asset_get_index("s_inv_bounty_cache_lv" + string(_level));
            i_index = 0;
        }
        
        image_speed = 0;
        
        if (global.language == 3)
        {
            mid_text = (_level == 6) ? "右键打开，优先获得未收录的非任务文物；全部收录后随机获得一件非任务文物。" : "右键打开，随机获得一件同等级装备或普通物品。";
            desc = "赏金商会密封的随机宝箱。若背包空间不足，奖励会掉落在角色附近。";
        }
        else
        {
            mid_text = (_level == 6) ? "Right-click for an uncollected non-quest artifact, or a random one after completing the collection." : "Right-click to receive equipment or an ordinary item of the same tier.";
            desc = "A sealed cache from the Bounty Guild. Rewards drop nearby if the inventory is full.";
        }
        
        if (_level >= 3 && _level <= 5)
        {
            var _progress_fn = asset_get_index("scr_bounty_revamp_unique_progress");
            
            if (_progress_fn != -1)
            {
                var _progress = script_execute(_progress_fn, _level);
                
                if (_progress[1] > 0 && _progress[0] == _progress[1])
                    mid_text += ("\n" + ((global.language == 3) ? "~lg~该阶独一无二已收齐，按普通规则开奖~/~" : "~lg~This tier's Unique collection is complete; ordinary rewards apply~/~"));
                else
                    mid_text += ("\n" + ((global.language == 3) ? "有概率获得~dp~独一无二~/~的物品。" : "May contain a ~dp~Unique~/~ item."));
            }
        }
        
        ds_map_set(data, "Name", name);
    }
    
    var _quote_fn = asset_get_index("scr_bounty_shop_update_special_price");
    
    if (_quote_fn != -1)
        script_execute(_quote_fn, _item);
    
    return true;
}
