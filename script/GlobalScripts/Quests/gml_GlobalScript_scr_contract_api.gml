function scr_contract_get(arg0, arg1)
{
    var _contract_map = ds_list_find_value(o_time_controller.contract_list, arg0);
    return ds_map_find_value(_contract_map, arg1);
}

function scr_contract_set(arg0, arg1, arg2)
{
    var _contract_map = ds_list_find_value(o_time_controller.contract_list, arg0);
    ds_map_replace(_contract_map, arg1, arg2);
}

function scr_contract_get_map(arg0)
{
    return ds_list_find_value(o_time_controller.contract_list, arg0);
}

function scr_contract_get_index(arg0)
{
    return ds_list_find_index(o_time_controller.contract_list, arg0);
}

function scr_contract_find_map_by_target(arg0)
{
    with (o_time_controller)
    {
        if (ds_exists(contract_list, ds_type_list))
        {
            var _size = ds_list_size(contract_list);
            
            for (var i = 0; i < _size; i++)
            {
                var _contract_map = ds_list_find_value(contract_list, i);
                
                if (ds_map_find_value(_contract_map, "isTaken"))
                {
                    var _target_list = ds_map_find_value(_contract_map, "Targets");
                    var _target_list_size = ds_list_size(_target_list) - 1;
                    
                    for (var j = 0; j < _target_list_size; j++)
                    {
                        var _task_list = ds_list_find_value(_target_list, j);
                        
                        if (ds_list_find_index(_task_list, arg0) >= 0)
                            return _contract_map;
                    }
                }
            }
        }
    }
    
    return -4;
}

function scr_contract_get_info(arg0, arg1, arg2 = false)
{
    if (arg0 == -4)
        return -4;
    
    if (!arg2)
        arg0 = scr_contract_get_map(arg0);
    
    var _id = ds_map_find_value(arg0, "contract_id");
    return ds_map_find_value(ds_map_find_value(global.contract_raw_data, _id), arg1);
}

function scr_contract_get_dungeon_info(arg0, arg1 = "dungeon_name")
{
    var _xy = ds_map_find_value(arg0, "Dungeon_Coordinate");
    var _result = "N/A";
    
    if (_xy != "0/0")
    {
        var _x = real(string_extract(_xy, "/", 0));
        var _y = real(string_extract(_xy, "/", 1));
        
        if (arg1 == "Boss_Name")
            _result = scr_dungeon_get_boss_name(_x, _y);
        else if (arg1 == "dungeon_name")
            _result = scr_dungeon_get_processed_name(_x, _y);
        else
            _result = scr_globaltile_dungeon_get(arg1, _x, _y);
    }
    
    return _result;
}

function scr_contract_exists(arg0, arg1 = global.playerGridX, arg2 = global.playerGridY)
{
    var _contractIndex = scr_globaltile_dungeon_get("contract_map", arg1, arg2, -4);
    
    if (_contractIndex != -4)
    {
        if (scr_contract_get(_contractIndex, "contract_id") == arg0)
            return true;
    }
    
    return false;
}

function scr_contract_get_value_for_dungeon(arg0 = "", arg1 = global.playerGridX, arg2 = global.playerGridY, arg3 = -4)
{
    var _contract = scr_globaltile_dungeon_get("contract_map", arg1, arg2);
    
    if (_contract != -4)
    {
        _contract = scr_contract_get_map(_contract);
        
        if (!__is_undefined(_contract))
            return ds_map_find_value_ext(_contract, arg0, arg3);
    }
    
    return arg3;
}
