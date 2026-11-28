var _dungeon_list_size = ds_list_size(global.dungeons);

for (var i = 0; i < _dungeon_list_size; i += 2)
{
    var _xx = ds_list_find_value(global.dungeons, i);
    var _yy = ds_list_find_value(global.dungeons, i + 1);
    var _dungeon = scr_globaltile_get("dungeon", _xx, _yy);
    
    if (!_dungeon)
    {
        show_message_async(string(_xx) + "  " + string(_yy));
    }
    else
    {
        var _dungeon_contract = ds_map_find_value(_dungeon, "contract_map");
        
        if (!__is_undefined(_dungeon_contract) && _dungeon_contract != -4)
        {
            var _contract_map = scr_contract_get_map(_dungeon_contract);
            
            if (!__is_undefined(_contract_map))
            {
                if (global.playerGridX != _xx || global.playerGridY != _yy)
                {
                    if (ds_map_find_value(_contract_map, "isTaken"))
                    {
                        if (!ds_map_find_value(_contract_map, "isComplete"))
                        {
                            var _contract_deadline = ds_map_find_value(_contract_map, "Contract_Deadline") - 1;
                            ds_map_replace(_contract_map, "Contract_Deadline", _contract_deadline);
                            
                            if (_contract_deadline <= 0)
                                scr_contract_delete(_contract_map, false);
                        }
                    }
                }
            }
        }
    }
}
