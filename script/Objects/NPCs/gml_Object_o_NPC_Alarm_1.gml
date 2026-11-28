if (village_xy[0] == 0)
{
    var _town = scr_glmap_getLocation(town);
    
    if (!__is_undefined(_town))
        village_xy = [_town.x, _town.y];
}

location_town = scr_globaltile_get("Location", global.playerGridX, global.playerGridY, town);
var _x = village_xy[0];
var _y = village_xy[1];
scr_units_sprites_init();
idle_spr = sprite_index;
globalGridX = global.playerGridX;
globalGridY = global.playerGridY;
scr_npc_list_add_dialog(chat_list, "chat");
scr_npc_list_add_dialog(no_chat, "no_chat");
var _news_change = false;

if (id_name != "" && !is_simple)
{
    var _npc_data = scr_globaltile_get("npc_data", _x, _y);
    
    if (_npc_data != -4)
    {
        var _globalData = ds_map_find_value(_npc_data, id_name);
        
        if (__is_undefined(_globalData))
        {
            if (name == "")
            {
                name = -4;
                
                while (name == -4)
                    name = scr_choose_text_between_tag(global.npc_names, sex + "_" + race);
                
                var index = ds_list_find_index(global.npc_names, name);
                
                if (index >= 0)
                {
                    name_index = index;
                    name = ds_list_find_value(global.npc_names, name_index);
                }
            }
            else
            {
                var index = ds_list_find_index(global.npc_constant_name, name);
                name_index = index;
            }
            
            _globalData = __dsDebuggerMapCreate();
            var _tradeList = __dsDebuggerListCreate();
            ds_map_add(_globalData, "name_index", name_index);
            ds_map_add(_globalData, "sprite_name", sprite_get_name(sprite_index));
            ds_map_add_list(_globalData, "trade_list", _tradeList);
            ds_map_add_list(_globalData, "singular_stock", __dsDebuggerListCreate());
            ds_map_add(_globalData, "current_floor", myfloor);
            ds_map_add(_globalData, "next_floor", myfloor);
            ds_map_add(_globalData, "transfer_delay", 7);
            ds_map_add(_globalData, "current_time", 0);
            ds_map_add(_globalData, "current_day", currentDay);
            ds_map_add(_globalData, "is_quest", false);
            ds_map_add(_globalData, "bonus_selling_price", 0);
            ds_map_add(_globalData, "bonus_buying_price", 0);
            ds_map_add(_globalData, "state", state);
            ds_map_add(_globalData, "is_restock", true);
            var _timestamp = scr_timeGetTimestamp();
            ds_map_add(_globalData, "restock_timestamp", _timestamp);
            ds_map_add(_globalData, "gold_restock_timestamp", _timestamp);
            ds_map_add_map(_npc_data, id_name, _globalData);
            _news_change = true;
            every_stock_update(false);
        }
        else
        {
            name_index = ds_map_find_value(_globalData, "name_index");
            
            if (name == "")
            {
                if (is_quest_npc)
                    name = ds_list_find_value(global.npc_constant_name, name_index);
                else
                    name = ds_list_find_value(global.npc_names, name_index);
                
                if (__is_undefined(name))
                {
                    name = scr_choose_text_between_tag(global.npc_names, sex + "_" + race);
                    var index = ds_list_find_index(global.npc_names, name);
                    
                    if (index >= 0)
                    {
                        name_index = index;
                        scr_npc_set_global_info("name_index", name_index);
                    }
                }
            }
            
            if (!__is_undefined(ds_map_find_value(_globalData, "sprite_name")))
            {
                sprite_index = __asset_get_index(ds_map_find_value(_globalData, "sprite_name"));
                
                if (sprite_index == -1)
                {
                    sprite_index = default_sprite;
                    ds_map_set(_globalData, "sprite_name", sprite_get_name(default_sprite));
                }
                
                spr = sprite_index;
            }
            
            currentDay = ds_map_find_value(_globalData, "current_day");
        }
    }
}

__dsDebuggerListClear(cought_list);

if (!is_simple)
{
    if (sex == "male")
        ds_list_add(cought_list, 1252, 1253, 1254, 1255);
    else
        ds_list_add(cought_list, 1261, 1262, 1263, 1264);
}

scr_npc_news_update(_news_change);
