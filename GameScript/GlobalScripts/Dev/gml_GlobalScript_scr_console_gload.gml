function scr_console_gload()
{
    if (!instance_exists(o_dungeon_controller))
    {
        print("Эта команда работает только внутри данжа");
        exit;
    }
    
    var _saveGraph = "";
    var _file = get_open_filename_ext("Dungeon save .dsav|*.dsav", "", working_directory, "Open a dungeon level");
    
    if (_file != "")
    {
        var _text = file_text_open_read(_file);
        _saveGraph = file_text_read_string(_text);
        file_text_close(_text);
    }
    else
    {
        exit;
    }
    
    var _mainGraph = scr_dungeonGetSaveGraph();
    var _json_string = base64_decode(_saveGraph);
    var _floorMap = __dsDebuggerJsonDecode(_json_string);
    
    if (_floorMap == -1)
    {
        print("Ошибка json");
        exit;
    }
    
    var _contract_number = ds_map_find_value(_floorMap, "contract_number");
    
    if (!__is_undefined(_contract_number) && _contract_number != -4)
    {
        var _contract_map = ds_list_find_value(global.contractsDatabaseList, _contract_number);
        
        with (o_time_controller)
            var _contract = scr_contract_add(_contract_map);
        
        ds_map_delete(_floorMap, "contract_number");
    }
    
    var _mod_name = ds_map_find_value(_floorMap, "Modification");
    
    if (!__is_undefined(_mod_name) && _mod_name != -4)
    {
        scr_globaltile_dungeon_set("dungeon_modification", _mod_name);
        ds_map_delete(_floorMap, "Modification");
    }
    
    ds_map_set(_mainGraph, "Floor" + string(o_dungeon_controller.settings.CurrentFloor), _floorMap);
    room_restart();
    print("Генерация успешно загружена");
}
