function scr_console_gsave()
{
    if (!instance_exists(o_dungeon_controller))
    {
        print("Эта команда работает только внутри данжа");
        exit;
    }
    
    var _json = "";
    
    with (o_dungeon_controller)
    {
        var _floorMap = scr_dungeonSaveGraph();
        var _contract_map = scr_globaltile_dungeon_get("contract_map");
        var _contract_number = -4;
        
        if (_contract_map != -4)
        {
            _contract_map = scr_contract_get_map(_contract_map);
            _contract_number = ds_map_find_value(_contract_map, "Position");
        }
        
        ds_map_set(_floorMap, "contract_number", _contract_number);
        ds_map_set(_floorMap, "Modification", settings.Modification);
        _json = json_encode(_floorMap);
        _json = base64_encode(_json);
        var file = get_save_filename_ext("Dungeon save .dsav|*.dsav", string(settings.DungeonType) + "-location" + scr_globaltile_get("Location") + "-tier" + string(settings.Tier) + string(settings.QuestType) + "-floor" + string(settings.CurrentFloor), working_directory, "Save a dungeon here");
        
        if (file != "")
        {
            var _text = file_text_open_write(file);
            file_text_write_string(_text, _json);
            file_text_close(_text);
        }
        else
        {
            exit;
        }
    }
    
    print("Генерация успешно сохранена");
}
