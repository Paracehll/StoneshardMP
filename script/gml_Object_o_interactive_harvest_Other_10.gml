if (!is_execute)
{
    scr_allturn();
    audio_play_sound(choose(snd_picking_berries_1, snd_picking_berries_2, snd_picking_berries_3, snd_picking_berries_4), 1, 0);
    var _growSpawnModifier = object_is(object_index, 4051) ? 1 : (scr_globaltile_generation_get("growSpawnModifier", global.playerGridX, global.playerGridY, 100) / 100);
    var _berryCountMax = ceil(irandom_range(1, 3) * _growSpawnModifier);
    
    if (scr_passive_skill_is_open(6750, 5376) && scr_chance_value(33))
        _berryCountMax += 1;
    
    if (_berryCountMax > 0)
    {
        var _colorsNamesArray = [];
        var _colorsNamesArrayLength = 0;
        
        repeat (_berryCountMax)
        {
            var _berryType = berryType;
            
            if (scr_chance_value(50) && scr_globaltile_situation_exists("pest"))
            {
                var _rotObjectName = object_get_name(_berryType) + "_rot";
                var _rotObject = __asset_get_index(_rotObjectName);
                
                if (_rotObject != -1)
                    _berryType = _rotObject;
            }
            
            with (scr_inventory_add_item(_berryType, 4748))
            {
                _colorsNamesArray[_colorsNamesArrayLength][0] = scr_actionsLogGetItemColorTag(scr_loot_color(id));
                _colorsNamesArray[_colorsNamesArrayLength][1] = scr_loot_name(id);
                _colorsNamesArrayLength++;
            }
        }
        
        if (_colorsNamesArrayLength > 0)
            scr_actionsLogItems("harvest", [scr_actionsLogGetName(5376)], _colorsNamesArray);
    }
    
    instance_destroy(highsign);
    highsign = -4;
    mask_index = s_empty;
    image_index = 1;
    is_execute = true;
    scr_unitInterractImpact();
    scr_unitInterractImpact(id, 5376, 250);
}
