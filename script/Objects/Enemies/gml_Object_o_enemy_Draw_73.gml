event_inherited();

if (global.enemyinfo)
{
    if (!is_dummy_ancestor)
    {
        var _to_draw = state;
        draw_text(x, y, string(_to_draw) + "\n" + string(grid_x) + "\n" + string(grid_y));
    }
    
    if (position_meeting(mouse_x, mouse_y, id))
    {
        scr_enemy_debug_draw();
        var _previousFont = draw_get_font();
        var _infoArray = [];
        array_push(_infoArray, "AP: " + string(alarmPercent));
        array_push(_infoArray, "HP: " + string(HP) + "/" + string(max_hp) + ", MP: " + string(MP));
        array_push(_infoArray, "DamageReceived: " + string(Damage_Received));
        array_push(_infoArray, "State: " + state);
        array_push(_infoArray, "WeaponDMG: " + string(Weapon_Damage) + ", Magic_Power: " + string(Magic_Power));
        array_push(_infoArray, "BodyPartDMG: " + string(Bodypart_Damage));
        array_push(_infoArray, "BlockChance: " + string(PRR));
        array_push(_infoArray, "BlockPower: " + string(Block_Power));
        array_push(_infoArray, "BlockRecovery: " + string(Block_Recovery));
        array_push(_infoArray, "HitChance: " + string(Hit_Chance));
        array_push(_infoArray, "FMB: " + string(FMB));
        array_push(_infoArray, "Miscast_Chance: " + string(Miscast_Chance));
        array_push(_infoArray, "EVS: " + string(EVS));
        array_push(_infoArray, "CRT: " + string(CRT));
        array_push(_infoArray, "CRTD: " + string(CRTD));
        array_push(_infoArray, "Miracle_Chance: " + string(Miracle_Chance));
        array_push(_infoArray, "Miracle_Power: " + string(Miracle_Power));
        array_push(_infoArray, "CTA: " + string(CTA));
        array_push(_infoArray, "Crit_Avoid: " + string(Crit_Avoid));
        array_push(_infoArray, "Lifesteal: " + string(Lifesteal));
        array_push(_infoArray, "Manasteal: " + string(Manasteal));
        var _bodyparts_string = "";
        var _bodyparts_array = Body_Part_available;
        var _bodyparts_array_length = array_length(_bodyparts_array);
        
        if (_bodyparts_array_length == 0)
        {
            array_push(_infoArray, "Bodyparts: N/A");
        }
        else
        {
            for (var _i = 0; _i < _bodyparts_array_length; _i++)
            {
                var _bodypart_key = _bodyparts_array[_i];
                
                if (_i != 0 && scr_isNumberEven(_i))
                {
                    array_push(_infoArray, _bodyparts_string);
                    _bodyparts_string = "";
                }
                
                if (_bodyparts_string != "")
                    _bodyparts_string += ", ";
                
                _bodyparts_string += (_bodypart_key + ": " + string(ds_map_find_value_ext(Body_Parts_map, _bodypart_key, -1)));
            }
            
            if (_bodyparts_string != "")
                array_push(_infoArray, _bodyparts_string);
        }
        
        array_push(_infoArray, "Pain_limit: " + string(Pain_Limit) + " Pain: " + string(Pain));
        array_push(_infoArray, "Morale: " + string(morale_value) + " / " + string(morale_max));
        array_push(_infoArray, "Morale K = " + string(morale_k));
        array_push(_infoArray, "Faction: " + faction);
        array_push(_infoArray, "Head_DEF: " + string(Head_DEF));
        array_push(_infoArray, "Body_DEF: " + string(Body_DEF));
        array_push(_infoArray, "Arms_DEF: " + string(Arms_DEF));
        array_push(_infoArray, "Legs_DEF: " + string(Legs_DEF));
        array_push(_infoArray, "Pelt_Durability: " + string(Pelt_Durability));
        array_push(_infoArray, "Vision: " + string(VSN));
        array_push(_infoArray, "Range: " + string(range));
        array_push(_infoArray, "Backfire_Damage: " + string(Backfire_Damage));
        array_push(_infoArray, "Arcane_Damage_Progress: " + string(Arcane_Damage_Progress));
        array_push(_infoArray, "Unholy_Damage_Progress: " + string(Unholy_Damage_Progress));
        array_push(_infoArray, "Sacred_Damage_Progress: " + string(Sacred_Damage_Progress));
        array_push(_infoArray, "Psionic_Damage_Progress: " + string(Psionic_Damage_Progress));
        array_push(_infoArray, "Fire_Damage_Progress: " + string(Fire_Damage_Progress));
        array_push(_infoArray, "Shock_Damage_Progress: " + string(Shock_Damage_Progress));
        array_push(_infoArray, "Poison_Damage_Progress: " + string(Poison_Damage_Progress));
        array_push(_infoArray, "Frost_Damage_Progress: " + string(Frost_Damage_Progress));
        array_push(_infoArray, "Caustic_Damage_Progress: " + string(Caustic_Damage_Progress));
        var _size = ds_list_size(buffs);
        
        for (var i = 0; i < _size; i++)
        {
            var _buff = ds_list_find_value(buffs, i);
            var _description = "";
            
            if (instance_exists(_buff) && _buff.object_index == o_temp_incr_atr)
            {
                var _exist_value = _buff.param;
                var _duration = _buff.duration;
                var _name = _buff.atr;
                var _source = scr_id_get_name(_buff.source);
                
                if (_duration == -4)
                    _duration = "";
                
                _description += (_name + " " + string(_exist_value) + " " + string(_duration) + " " + string(_source));
                array_push(_infoArray, _description);
            }
        }
        
        if (instance_exists(target))
            array_push(_infoArray, "target: " + string(object_get_name(target.object_index)));
        
        var columns = 3;
        var _infoArrayLength = array_length(_infoArray);
        var rowsPerColumn = ceil(_infoArrayLength / columns);
        var _offsetY = 12;
        var _offsetX = 150;
        var base_x = x - 200;
        var base_y = y - 150;
        draw_set_font(global.f_dmg);
        draw_set_halign(fa_left);
        
        for (var _i = 0; _i < _infoArrayLength; _i++)
        {
            var col = floor(_i / rowsPerColumn);
            var row = _i % rowsPerColumn;
            scr_draw_text_transformed_shadow(base_x + (col * _offsetX), (base_y - ((rowsPerColumn * _offsetY) / 2)) + (_offsetY * row), _infoArray[_i], 0.5, 0.5, 0, 16777215);
        }
        
        scr_draw_text_transformed_shadow(base_x + 328, base_y - 228, morale_max_debug, 0.5, 0.5, 0, 16777215, 1);
        draw_set_font(_previousFont);
    }
}
