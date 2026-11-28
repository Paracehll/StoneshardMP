function scr_graves_generation()
{
    var _gravelist = __dsDebuggerListCreate();
    
    repeat (1)
    {
        if (scr_chance_value(30))
        {
            var _gravePresetMaxWidth = 78;
            var _gravePresetMaxHeight = 104;
            var _offset = 52;
            var _flag = true;
            var _cellsBarrier = 520;
            var _xCenter = room_width / 2;
            var _yCenter = room_height / 2;
            var _xBorder = _gravePresetMaxWidth + _offset;
            var _yBorder = _gravePresetMaxHeight + _offset;
            var _xPos = choose(irandom_range(_offset, _xCenter - _xBorder - _cellsBarrier), irandom_range(_xCenter + _offset + _cellsBarrier, room_width - _xBorder));
            var _yPos = choose(irandom_range(_offset, _yCenter - _yBorder - _cellsBarrier), irandom_range(_yCenter + _offset + _cellsBarrier, room_height - _yBorder));
            var _xx = scr_round_cell(_xPos);
            var _yy = scr_round_cell(_yPos);
            
            with (c_questplace)
            {
                if (point_distance(x, y, _xx, _yy) < 500)
                {
                    _flag = false;
                    break;
                }
            }
            
            if (_flag)
            {
                ds_list_add(_gravelist, "r_prce_Grave07", "r_prce_Grave09", "r_prce_Grave06", "r_prce_Grave05", "r_prce_Grave08", "r_prce_Grave04");
                
                if (scr_globaltile_get("Biome") == "Steppe")
                    ds_list_add(_gravelist, "r_prce_Grave10Steppe", "r_prce_Grave11Steppe");
                else
                    ds_list_add(_gravelist, "r_prce_Grave01Mid", "r_prce_Grave02Mid", "r_prce_Grave10Mid");
                
                ds_list_shuffle(_gravelist);
                var _presetName = ds_list_find_value(_gravelist, 0);
                scr_locationRoomEntityInitDataSet("static", "grave", "default");
                scr_preset_create(_xx, _yy, _presetName, global.presets_map_encounter);
                scr_locationRoomEntityInitDataResetPrevious();
            }
        }
    }
    
    _gravelist = __dsDebuggerListDestroy(_gravelist);
}
