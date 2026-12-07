function scr_enemyArcherChangeToMelee()
{
    var _result = false;
    
    if (is_shoot)
    {
        var _baseName = scr_string_exclude(sprite_get_name(default_sprite), "_fight");
        var _meleeSpriteIndex = __asset_get_index(_baseName + "_melee");
        var _meleeSpriteExists = sprite_exists(_meleeSpriteIndex);
        
        if (_meleeSpriteExists)
        {
            sprite_index = _meleeSpriteIndex;
            default_sprite = _meleeSpriteIndex;
            spr = _meleeSpriteIndex;
            _result = true;
            scr_set_hl();
            scr_enemyArcherChangeToMeleeParam();
            
            if (scr_actionsLogVisible())
                scr_actionsLog("rangerMelee", [scr_actionsLogGetName(id)]);
        }
    }
    
    return _result;
}

function scr_enemyArcherChangeToMeleeParam()
{
    var _hp = HP;
    unitParamName += " Melee";
    var _name = name;
    var _desc = desc;
    scr_param(unitParamName, false);
    name = _name;
    desc = _desc;
    HP = _hp;
    brange = 1;
    range = brange;
    is_shoot = false;
    
    if (instance_is(target, 3804))
    {
        var _map = Received_Damage_Priority;
        var _key = ds_map_find_first(_map);
        
        repeat (ds_map_size(_map))
        {
            if (_key != string(target.id))
                ds_map_set(_map, _key, 0);
            
            _key = ds_map_find_next(_map, _key);
        }
        
        scr_enemy_target_priority_add(target, 30);
    }
    
    scr_enemy_change_skill_set(UnknownEnum.Value_2);
}

function scr_IsEnemyCanSwitchToArcher()
{
    return is_can_switch_to_archer;
}

function scr_enemyArcherChangeToRange()
{
    if (!is_shoot)
    {
        if (fight_sprite != -4)
        {
            scr_npc_change_sprite_idle(fight_sprite);
        }
        else
        {
            var _range_sprite_name = scr_string_exclude(sprite_get_name(sprite_index), "_melee");
            var _range_sprite_index = __asset_get_index(_range_sprite_name);
            
            if (!sprite_exists(_range_sprite_index))
                return false;
            
            sprite_index = _range_sprite_index;
            
            if (!is_o_NPC_ancestor)
                default_sprite = _range_sprite_index;
            
            spr = _range_sprite_index;
        }
        
        scr_set_hl();
        scr_enemyArcherChangeToRangeParam();
        scr_actionsLog("rangerRanged", [scr_actionsLogGetName(id)]);
    }
    
    return true;
}

function scr_enemyArcherChangeToRangeParam()
{
    var _hp = HP;
    
    if (!string_ends_with(unitParamName, " Melee"))
        return false;
    
    unitParamName = scr_string_exclude(unitParamName, " Melee");
    scr_param(unitParamName, false);
    HP = _hp;
    is_shoot = true;
    scr_enemy_change_skill_set(UnknownEnum.Value_1);
    return true;
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_2
}
