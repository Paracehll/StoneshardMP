event_inherited();
var isDungeon = instance_exists(o_dungeon_controller) && !o_dungeon_controller.isCustomLoad;
tier = isDungeon ? o_dungeon_controller.settings.Tier : scr_globaldungeonTierGet();
faction = scr_globaltile_dungeon_get("dungeon_faction", global.playerGridX, global.playerGridY, "Any");
dungeonType = scr_globaltile_dungeon_get("dungeon_type", global.playerGridX, global.playerGridY, "Any");
disabledMobType = "";
faction = scr_faction_get_faction(faction);

if (0 || global.playerGridX == -4)
{
    tier = 1;
    faction = "Vampire";
}

if (isDungeon)
{
    mobData = scr_dungeonSpawnsGroup(tier, faction, dungeonType);
    
    if (mobData == -4)
    {
        instance_destroy();
        exit;
    }
    
    slotList = ds_map_find_value(mobData, "enemiesList");
    var _modification = o_dungeon_controller.settings.Modification;
    
    switch (_modification)
    {
        case "spirits":
            event_user(1);
            break;
        
        case "summoning":
            var _category1 = scr_GetMobParametrSearchIndexSimple("category1");
            var _mobIndex = scr_GetMobParametrSearchIndexSimple("ID");
            var _array = global.enemy_balance_csv;
            var _arrayTmp = global.enemy_balance_csv;
            
            for (var i = 0; i < array_length(_array); i++)
            {
                if (_array[i][_mobIndex] == "o_proselyte_blood_golem")
                    _array[i][_category1] = "Expendable";
            }
            
            global.enemy_balance_csv = _array;
            event_user(1);
            global.enemy_balance_csv = _arrayTmp;
            break;
        
        default:
            disabledMobType = "spectre";
            event_user(1);
            break;
    }
}
