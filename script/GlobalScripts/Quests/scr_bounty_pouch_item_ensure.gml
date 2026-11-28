function scr_bounty_pouch_item_ensure()
{
    var _get_item = asset_get_index("scr_bounty_pouch_get_item");
    
    if (_get_item == -1)
        return false;
    
    var _item = script_execute(_get_item, argument[0]);
    
    if (!instance_exists(_item))
        return false;
    
    var _idName = ds_map_find_value_ext(_item.data, "idName", "");
    
    if (_item.object_index == asset_get_index("o_inv_bounty_basket"))
        _idName = "bounty_basket";
    else if (_item.object_index == asset_get_index("o_inv_bounty_moneybag"))
        _idName = "BountyMoneybag";
    
    if (_idName == "bounty_basket")
    {
        var _migrate_layout = asset_get_index("scr_bounty_pouch_migrate_basket_layout");
        
        if (_migrate_layout != -1)
            script_execute(_migrate_layout, _item);
        
        with (_item)
        {
            idName = "bounty_basket";
            ds_map_replace(data, "idName", "bounty_basket");
            contentType = asset_get_index("o_inv_slot");
            cells_x_size = 4;
            cells_y_size = 3;
            base_price = 24000;
            price = base_price;
            additional_category = "BountyBasket";
            var _wear_suffix = (scr_atr("sexKey") == "Female") ? "_female" : "";
            char_sprite = asset_get_index("s_char_backpack_treasure" + _wear_suffix);
            
            if (!sprite_exists(char_sprite))
                char_sprite = asset_get_index("s_char_backpack_treasure");
            
            char_upper_sprite = asset_get_index("s_char_upper_backpack_treasure" + _wear_suffix);
            
            if (!sprite_exists(char_upper_sprite))
                char_upper_sprite = asset_get_index("s_char_upper_backpack_treasure");
            
            if (global.language == 3)
            {
                name = "随机寻宝背包";
                mid_text = "击杀敌人后，背包中偶尔会出现非任务 ~y~贵重物品~/~。\nBoss等级越高，越容易生成基础价格更高的物品。";
                desc = "这是作者最喜欢的背包，上面刻着 未完待续 等字样，可能还会有更多的更新吧？有一点需要注意，就是不要把赏金钱袋放到这个背包里哦！";
            }
            else
            {
                name = "Random Treasure Backpack";
                mid_text = "Slain enemies may leave a non-quest ~y~valuable~/~ in this backpack.\nHigher-tier bosses are more likely to generate items with a higher base price.";
                desc = "This is the author's favorite backpack. The words To Be Continued are carved into it, suggesting there may be more updates to come.";
            }
            
            ds_map_replace(data, "Name", name);
            ds_map_replace(data, "Colour", make_colour_rgb(229, 193, 85));
            ds_map_set(data, "bp_schema_version", 2);
        }
        
        return true;
    }
    
    if (_idName != "BountyMoneybag")
        return false;
    
    var _legacy_upgraded = ds_map_find_value_ext(_item.data, "bp_upgraded", false);
    var _level = ds_map_find_value_ext(_item.data, "bp_level", _legacy_upgraded ? 2 : 1);
    _level = clamp(round(_level), 1, 4);
    
    if (!ds_map_exists(_item.data, "bp_level"))
        ds_map_add(_item.data, "bp_level", _level);
    else
        ds_map_replace(_item.data, "bp_level", _level);
    
    if (!ds_map_exists(_item.data, "bp_upgraded"))
        ds_map_add(_item.data, "bp_upgraded", _level >= 2);
    else
        ds_map_replace(_item.data, "bp_upgraded", _level >= 2);
    
    if (!ds_map_exists(_item.data, "bp_upgrade_ready"))
        ds_map_add(_item.data, "bp_upgrade_ready", false);
    
    if (!ds_map_exists(_item.data, "bp_full_amount"))
        ds_map_add(_item.data, "bp_full_amount", 0);
    
    if (!ds_map_exists(_item.data, "bp_ready_mode"))
    {
        ds_map_add(_item.data, "bp_ready_mode", 1);
        ds_map_replace(_item.data, "bp_upgrade_ready", false);
        ds_map_replace(_item.data, "bp_full_amount", 0);
    }
    
    if (!ds_map_exists(_item.data, "bp_cleared_level"))
        ds_map_add(_item.data, "bp_cleared_level", _level);
    
    var _cleared_level = ds_map_find_value_ext(_item.data, "bp_cleared_level", 0);
    
    if (_level > 1 && _cleared_level < _level)
    {
        var _clear_fn = asset_get_index("scr_bounty_pouch_clear_contents");
        
        if (_clear_fn != -1 && script_execute(_clear_fn, _item))
        {
            ds_map_replace(_item.data, "bp_cleared_level", _level);
            ds_map_replace(_item.data, "bp_upgrade_ready", false);
        }
    }
    
    var _ready = ds_map_find_value_ext(_item.data, "bp_upgrade_ready", false);
    
    if (_level >= 4 && _ready)
    {
        _ready = false;
        ds_map_replace(_item.data, "bp_upgrade_ready", false);
    }
    
    with (_item)
    {
        idName = "BountyMoneybag";
        ds_map_replace(data, "idName", "BountyMoneybag");
        
        if (_level >= 4)
        {
            contentType = asset_get_index("o_inv_slot");
            additional_category = "BountyRandomPouch";
        }
        else
        {
            contentType = asset_get_index("o_inv_gold_parent");
            additional_category = "";
        }
        
        if (global.language == 3)
        {
            if (_level == 1)
            {
                name = "赏金钱袋";
                mid_text = "只要随身携带，击杀敌人时便会自动生成 ~y~赏金~/~。\n装满金币后可升级为 ~y~爆金钱袋~/~。\n";
                desc = "这个钱袋是作者在游玩暮落射手-凯薇恩时，因为打副本后总是没有金币购买箭矢，而创作出来的。这样应该就不会再缺金币了。";
            }
            else if (_level == 2)
            {
                name = "爆金钱袋";
                mid_text = "只要随身携带，击杀敌人时会自动生成更多的 ~y~赏金~/~。\n装满金币后可升级为 ~y~古币钱袋~/~。\n";
                desc = "作者觉得角色居然装满了赏金钱袋，那么升级后就应该奖励更多倍率的赏金。";
            }
            else if (_level == 3)
            {
                name = "古币钱袋";
                mid_text = "击杀敌人时，可能生成金币，也可能生成 ~y~古代钱币~/~。\n装满古代钱币后可升级为 ~y~随机钱袋~/~。\n";
                desc = "应该没人会喜欢这个阴沉的灰色袋子吧，至少作者是这么认为。";
            }
            else
            {
                name = "随机钱袋";
                mid_text = "击杀敌人时，可能生成金币或占一格的非任务 ~y~贵重物品~/~；\nBoss等级越高，越容易生成基础价格更高的物品。贵重物品奖励偶尔会替换为 ~y~隐藏物品~/~。";
                desc = "如果路人捡到了这个袋子，肯定会笑得合不拢嘴。";
            }
        }
        else if (_level == 1)
        {
            name = "Bounty Pouch";
            mid_text = "While carried, slain enemies automatically generate ~y~bounty~/~.\nFill it with crowns to upgrade to a ~y~Goldburst Pouch~/~.\n";
            desc = "Xiaoyi created this pouch while playing Duskfall Archer - Kaiwen, after repeatedly finishing dungeons without enough crowns to buy arrows. This should put an end to that problem.";
        }
        else if (_level == 2)
        {
            name = "Goldburst Pouch";
            mid_text = "While carried, slain enemies automatically generate more ~y~bounty~/~.\nFill it with crowns to upgrade to an ~y~Ancient Coin Pouch~/~.\n";
            desc = "Xiaoyi decided that anyone who managed to fill the Bounty Pouch deserved a higher bounty multiplier after upgrading it.";
        }
        else if (_level == 3)
        {
            name = "Ancient Coin Pouch";
            mid_text = "Slain enemies may generate crowns and ~y~Ancient Coins~/~.\nFill it with Ancient Coins to upgrade to a ~y~Random Pouch~/~.\n";
            desc = "No one could possibly like this gloomy gray pouch. At least, that is what Xiaoyi thinks.";
        }
        else
        {
            name = "Random Pouch";
            mid_text = "Slain enemies may generate crowns and a 1x1 non-quest ~y~valuable~/~;\nhigher-tier bosses favor higher base prices. Valuable rewards may become a ~y~hidden item~/~.";
            desc = "Any passerby who found this pouch would surely be grinning from ear to ear.";
        }
        
        if (_level < 4)
        {
            var _progress_fn = asset_get_index("scr_bounty_revamp_upgrade_progress");
            
            if (_progress_fn != -1)
                mid_text += script_execute(_progress_fn, id);
        }
        
        ds_map_replace(data, "Name", name);
        ds_map_replace(data, "Colour", make_colour_rgb(229, 193, 85));
        ds_map_set(data, "bp_schema_version", 2);
        
        if (_level == 1)
            s_index = asset_get_index("s_inv_bounty_pouch_lv1");
        else if (_level == 2)
            s_index = asset_get_index("s_inv_bounty_pouch_lv2");
        else if (_level == 3)
            s_index = asset_get_index("s_inv_bounty_pouch_lv3");
        else
            s_index = asset_get_index("s_inv_bounty_pouch_lv4");
    }
    
    return true;
}
