var _id = -4;
var _is_dialogue_item = false;

if (instance_exists(o_player))
{
    var _drop_x = o_player.x;
    var _drop_y = o_player.y;
    
    if (variable_instance_exists(id, "isNormalDropCoordinates") && !isNormalDropCoordinates)
    {
        _drop_x = drop_x;
        _drop_y = drop_y;
    }
    else
    {
        scr_actionsLogItem("playerDropItems", [scr_actionsLogGetName(5376)], scr_actionsLogGetItemColorTag(scr_loot_color(id)), scr_loot_name(id));
    }
    
    with (o_dialogue)
    {
        if (other.id == item)
            _is_dialogue_item = true;
    }
    
    scr_item_select(false);
    
    with (script_execute(drop_script, _drop_x, _drop_y, 9744))
    {
        _id = id;
        type = other.type;
        is_new = false;
        inv_object = asset_get_index("o_inv_bounty_moneybag");
        data = __dsDebuggerMapDestroy(data);
        data = ds_map_clone(other.data);
        gml_Script_scr_bounty_pouch_item_ensure(id);
        scr_item_set_stollen();
        Material = other.Material;
        drop_gui_sound = other.drop_gui_sound;
        var _bounty_stack = ds_map_find_value_ext(data, "Stack", 0);
        
        if (_bounty_stack > 0)
        {
            if (global.language == 3)
                name += ("（" + string(_bounty_stack) + "）");
            else
                name += (" (" + string(_bounty_stack) + ")");
            
            ds_map_replace(data, "Name", name);
        }
        
        var _idname = ds_map_find_value(data, "idName");
        sprite_index = scr_item_get_asset(_idname, "loot_sprite");
        
        if (sprite_index == -4 || sprite_index == undefined)
        {
            var _bounty_level = ds_map_find_value_ext(data, "bp_level", 1);
            
            if (_bounty_level == 1)
                sprite_index = asset_get_index("s_loot_bounty_pouch_lv1");
            else if (_bounty_level == 2)
                sprite_index = asset_get_index("s_loot_bounty_pouch_lv2");
            else if (_bounty_level == 3)
                sprite_index = asset_get_index("s_loot_bounty_pouch_lv3");
            else
                sprite_index = asset_get_index("s_loot_bounty_pouch_lv4");
        }
        
        image_index = other.i_index;
        i_index = other.i_index;
        is_throw = other.is_throw;
        event_user(1);
        base_price = other.base_price;
        
        if (global.language == 3)
        {
            mid_text = "击杀敌人时自动生成 ~y~赏金~/~";
            desc = "只要随身携带，击杀敌人时便会自动生成赏金，且会根据敌人的强度生成不同金额。";
        }
        else
        {
            mid_text = "Automatically generates ~y~bounty~/~ from slain enemies";
            desc = "While carried, it automatically generates bounty from slain enemies, with the amount scaling to the enemy's strength.";
        }
    }
}

scr_item_destroy(id, false);
loot_object = _id;

if (_is_dialogue_item)
{
    with (o_dialogue)
        item = _id;
}

if (!forced_drop)
    scr_allturn();
