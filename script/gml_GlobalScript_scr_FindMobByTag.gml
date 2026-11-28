function scr_FindMobByTag(arg0, arg1 = "Any", arg2 = 0, arg3 = "", arg4 = "Any", arg5 = true, arg6 = "")
{
    var _array = global.enemy_balance_csv;
    var _arrayLength = array_length(_array);
    var _category1 = scr_GetMobParametrSearchIndexSimple("category1");
    var _category2 = scr_GetMobParametrSearchIndexSimple("category2");
    var _mobIndex = scr_GetMobParametrSearchIndexSimple("ID");
    var _mobFaction = scr_GetMobParametrSearchIndexSimple("faction");
    var _mobTier = scr_GetMobParametrSearchIndexSimple("Tier");
    var _mobType = scr_GetMobParametrSearchIndexSimple("type");
    var _patternIndex = -4;
    var _tempArray = [];
    var _finalArray = [];
    var _realMob = __asset_get_index(arg0);
    
    if (_realMob)
        return _realMob;
    
    if (arg6 != "")
        _patternIndex = scr_GetMobParametrSearchIndexSimple("pattern");
    
    _tempArray = [];
    
    for (var i = 1; i < _arrayLength; i++)
    {
        var _arrayTier = _array[i][_mobTier];
        var _arrayCategory1 = _array[i][_category1];
        var _arrayCategory2 = _array[i][_category2];
        
        if (_patternIndex != -4)
        {
            if (arg6 != _array[i][_patternIndex])
                continue;
        }
        
        if (arg1 == "Any" || arg1 == _array[i][_mobFaction])
        {
            if (arg4 == "Any" || arg4 == _array[i][_mobType])
            {
                if (_arrayCategory1 == arg0 || _arrayCategory2 == arg0 || (arg0 == "Any" && _arrayCategory1 != "Boss" && _arrayCategory1 != "Cave Boss" && _arrayCategory1 != "Tech"))
                {
                    if ((!arg5 && (arg2 - 1) == real(_arrayTier)) || arg2 == real(_arrayTier) || arg2 == 0)
                    {
                        if (_array[i][_mobType] != arg3)
                            array_push(_tempArray, _array[i][_mobIndex]);
                    }
                }
            }
        }
    }
    
    __show_debug_message("__MOBS SPAWN__");
    __show_debug_message(arg0);
    __show_debug_message(_tempArray);
    array_shuffle(_tempArray);
    
    if (array_length(_tempArray))
        return __asset_get_index(_tempArray[0]);
    else if (scr_chance_value(90))
        return scr_FindMobByTag("Any", arg1, arg2, arg3, arg4, arg5, arg6);
    else
        return -4;
}

function findGroupeByType(arg0 = global.dungeon_mobs_spawn)
{
    var size = ds_map_size(arg0);
    var key = ds_map_find_first(arg0);
    var _array = [];
    
    for (var i = 0; i < size; i++)
    {
        var _rowmap = ds_map_find_value(arg0, key);
        
        if (ds_map_find_value(_rowmap, "Template_Type") == "Normal")
        {
            array_push(_array, ds_map_find_value(_rowmap, "Enemy1"));
            array_push(_array, ds_map_find_value(_rowmap, "Enemy2"));
            array_push(_array, ds_map_find_value(_rowmap, "Enemy3"));
            array_push(_array, ds_map_find_value(_rowmap, "Enemy4"));
            array_push(_array, ds_map_find_value(_rowmap, "Enemy5"));
            array_push(_array, ds_map_find_value(_rowmap, "Enemy6"));
        }
        
        key = ds_map_find_next(arg0, key);
    }
}

function scr_generateMobGroupTags(arg0 = "Any", arg1 = 0)
{
    var _tags = choose(["Fighter", "Fighter"], ["Fighter", "Ranger, Mage"], ["Tank", "Fighter, Ranger, Mage, Tank, Assassin"], ["Support", "Fighter, Tank, Assassin"], ["Expendable", "Fighter, Ranger, Mage, Tank, Assassin"], ["Assassin", "Fighter"], ["Assassin", "Ranger, Mage"]);
    
    if (scr_chance_value(20))
        _tags = choose(["Fighter", "Fighter", "Ranger, Mage"], ["Fighter", "Fighter", "Fighter"], ["Tank", "Support", "Ranger, Mage"], ["Expendable", "Expendable", "Fighter, Ranger", "Mage, Support"], ["Fighter", "Assassin", "Ranger"], ["Expendable", "Expendable", "Assassin", "Support"], ["Assassin", "Support", "Ranger"]);
    
    if (scr_chance_value(5))
    {
        if ((arg0 == "Undead" || arg0 == "Vampire") && arg1 == 1)
            _tags = ["o_rat, o_bat", "o_rat", "o_rat", "o_rat"];
        
        if (arg0 == "Undead")
        {
            if (arg1 == 2)
                _tags = choose(["o_ghoul_small", "o_zombieAxe, o_zombieDagger, o_zombiePitchfork, o_zombie"], ["o_ghoul_small", "o_rat, o_bat", "o_rat, o_bat"]);
            else if (arg1 == 3)
                _tags = choose(["o_ghoul_medium", "o_ghoul_small", "o_rat, o_bat"], ["o_ghoul_large", "o_ghoul_medium", "o_ghoul_small"], ["Expendable", "Expendable", "o_zombieGuardSword, o_zombieGuardSpear, o_zombieGuardHalberd, o_zombieBrigandSword", "o_zombieGuardSword, o_zombieGuardSpear, o_zombieGuardHalberd, o_zombieBrigandSword", "o_zombieAxe, o_zombieDagger, o_zombiePitchfork\to_zombieAxe, o_zombieDagger, o_zombiePitchfork"], ["o_ghast", "o_zombieAxe, o_zombieDagger, o_zombiePitchfork, o_zombie", "o_ghoul_small, o_zombieAxe, o_zombieDagger, o_zombiePitchfork, o_zombie", "o_skeleton_swordsman, o_skeleton_axeman, o_skeleton_maceman", "o_skeleton_swordsman, o_skeleton_axeman, o_skeleton_maceman", "o_skeleton_swordsman, o_skeleton_axeman, o_skeleton_maceman"], ["o_ghast", "o_ghoul_small", "o_ghoul_small"], ["o_ghoul_small", "o_ghoul_small", "o_ghoul_small", "o_ghoul_small", "o_ghoul_small", "o_ghoul_small"]);
        }
    }
    
    return _tags;
}

function scr_generateMobGroupTagsLand()
{
    var _tags = choose([choose("Fighter", "Assassin"), choose("Fighter", "Tank"), choose("Ranger", "Mage", "Fighter")], ["Fighter", choose("Fighter", "Tank", "Expendable"), choose("Fighter", "Assassin", "Ranger")], [choose("Fighter", "Ranger"), choose("Fighter", "Mage"), "Fighter", choose("Fighter", "Assassin")], ["Fighter", choose("Fighter", "Tank"), choose("Fighter", "Assassin"), choose("Fighter", "Ranger", "Mage"), choose("Fighter", "Ranger", "Mage")], ["Fighter", choose("Fighter", "Tank"), choose("Fighter", "Assassin"), choose("Ranger", "Mage", "Support"), choose("Ranger", "Mage", "Assassin")]);
    return _tags;
}
