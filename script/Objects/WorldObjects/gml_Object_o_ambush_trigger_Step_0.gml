var _spawnTierMin = 1;
var _spawnTierMax = 1;

with (o_biome_generation_controller)
{
    _spawnTierMin = spawnTierMin;
    _spawnTierMax = spawnTierMax;
}

if (place_meeting(x, y, o_player))
{
    var _lvl = scr_atr("LVL");
    var _number = 0;
    
    with (o_player)
    {
        var _cnt = 0;
        var _len = 350;
        var _offset = random(360);
        var _tier = scr_globaltile_generation_get("spawnTier", global.playerGridX, global.playerGridY, 1);
        var _mobData = scr_surfaceSpawnsGroup("Hostile", _tier, "Any", "Brigand");
        var _slotList = ds_map_find_value(_mobData, "enemiesList");
        var _slotArray = ds_list_find_value(_slotList, _cnt);
        var _spawnedMobString = ds_list_find_value(_slotArray, irandom(ds_list_size(_slotArray) - 1));
        
        for (var i = 0; i < 1800; i += 72)
        {
            var xx = x + lengthdir_x(_len, i + _offset);
            var yy = y + lengthdir_y(_len, i + _offset);
            
            if (!scr_pat_prototype(xx, yy, 0, 0))
            {
                if (xx > 0 && yy > 0 && xx < room_width && yy < room_height)
                {
                    var enemy = scr_FindMobByTag(_spawnedMobString, "Brigand", irandom_range(_spawnTierMin, _spawnTierMax), "", "Any", true);
                    
                    with (scr_enemy_create(xx, yy, enemy, 0))
                    {
                        visible = false;
                        __dsDebuggerListClear(idle_animation);
                        scr_stateAttackAbs();
                        _cnt++;
                    }
                }
            }
            
            if (_cnt >= ds_list_size(_slotList))
                break;
        }
        
        if (_cnt > 0)
        {
            scr_random_speech("Ambush", 100, id, true);
            scr_stop_player(true);
        }
    }
    
    instance_destroy();
}
