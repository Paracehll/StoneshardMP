event_inherited();

if (0 || global.playerGridX == -4)
    exit;

if (instance_exists(o_controller))
{
    var _contract_index = scr_globaltile_dungeon_get("contract_map");
    var _bossString = scr_globaltile_dungeon_get("Boss_Type");
    
    if (_bossString != "")
    {
        var _bossArray = string_split_custom(_bossString, ",");
        var _length = array_length(_bossArray);
        var _arrayPlaces = [0, 0];
        
        for (var _i = 0; _i < _length; _i++)
        {
            if (_i >= 1)
                _arrayPlaces = scr_free_tile_array(x, y, 1);
            
            var _entityID = scr_enemy_create(x + _arrayPlaces[0], y + _arrayPlaces[1], __asset_get_index(_bossArray[_i]), false);
            
            with (_entityID)
            {
                if (_i == 0)
                {
                    scr_dungeon_miniboss_update_name();
                    
                    if (_contract_index >= 0)
                        ds_map_add(data, "is_quest_item", true);
                }
            }
            
            array_push(entitiesIDsArray, _entityID);
        }
    }
    else
    {
        show_message_async(scr_globaltile_dungeon_get("Boss_type"));
    }
}
