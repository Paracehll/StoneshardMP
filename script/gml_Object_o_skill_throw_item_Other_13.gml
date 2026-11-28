if (!instance_exists(o_player))
    exit;

if (instance_exists(o_state_irrationality) && scr_chance_value(5 + (5 - (scr_atr("Morale") / 10)) + (5 - (scr_atr("Sanity") / 10))))
{
    scr_skill_call_buff(6161, 5376, parent);
}
else
{
    var _k = 1;
    
    if (is_weapon)
        _k = scr_weapon_balance(parent, "Hit_Chance");
    
    var _target;
    
    with (o_player)
    {
        _target = scr_projectile_target(other.target.x, other.target.y, other.target);
        
        if (_target.object_index != o_attacked_target)
            _target = scr_shoot_target_miss(other.target, id, other.isSlingThrow ? o_player.Hit_Chance : (((35 + (1.5 * PRC) + (1.5 * AGL) + other.parent.Hit_Bonus) * _k) - (0.5 * _target.EVS)), false);
    }
    
    var _loot_object, _balance, _index, _weight, _material, _destroyOnHit, _isLiquid, _isContainer, _category, _dmg, _type, _is_alcohol, _is_beverage, _duration_change;
    
    with (parent)
    {
        _loot_object = -4;
        _weight = Weight;
        _material = Material;
        _destroyOnHit = DestroyOnHit;
        _isLiquid = IsLiquid;
        _isContainer = IsContainer;
        _category = Category;
        _balance = Balance;
        _type = type;
        _dmg = ds_map_find_value(data, "DMG");
        _index = i_index;
        _is_alcohol = false;
        _is_beverage = false;
        _duration_change = duration_change;
        
        if (other.isSlingThrow)
        {
            slingCRT = other.slingCRT;
            slingRange = other.slingRange;
            slingDamage = other.slingDamage;
            slingHit_Chance = other.slingHit_Chance;
            slingCRT = other.slingCRT;
        }
        
        if (!__is_undefined(_dmg))
            _dmg *= DurDecrease;
        
        if (!object_is_ancestor(object_index, o_inv_dishes))
        {
            if (ds_list_find_index(category, "alcohol") >= 0)
                _is_alcohol = true;
            
            if (ds_list_find_index(category, "beverage") >= 0)
                _is_beverage = true;
        }
        
        if (other.torch_set_lit)
            scr_torch_on();
        
        if (can_stack && stack >= 1 && object_index != o_inv_caravan_fodder)
        {
            var _object = __asset_get_index("o_loot_" + string_replace(object_get_name(object_index), "o_inv_", ""));
            stack -= 1;
            var _has_owner = ds_map_find_value_ext(data, "HasOwner", -4);
            var _town = ds_map_find_value_ext(data, "Town", "N/A");
            var _stolen_days = ds_map_find_value_ext(data, "Stolen_Days", -4);
            var _stolen_days_stamp = ds_map_find_value_ext(data, "Stolen_Days_Timestamp", -4);
            
            with (scr_loot_drop(_target.x, _target.y, _object))
            {
                stack = 1;
                _loot_object = id;
                
                if (_has_owner != -4)
                    scr_item_crime_transfer(_has_owner, _town, _stolen_days, _stolen_days_stamp);
                
                is_throw = true;
                event_user(1);
            }
            
            if (stack <= 0)
                scr_item_destroy();
            else
                scr_item_stack_build();
        }
        else
        {
            isNormalDropCoordinates = false;
            forced_drop = true;
            drop_x = _target.x;
            drop_y = _target.y;
            is_throw = true;
            event_user(15);
            _loot_object = loot_object;
            var _dishes_asset = dishes_object;
            
            if (_dishes_asset != -4)
            {
                var _dishes_name = object_get_name(dishes_object);
                _dishes_asset = __asset_get_index(string_replace(_dishes_name, "o_inv_", "o_loot_"));
            }
            
            with (_loot_object)
                dishes_object = _dishes_asset;
        }
    }
    
    with (_loot_object)
    {
        Balance = _balance;
        event_user(2);
        visible = false;
        culling = 0;
        scr_consum_food_choose_plate(_index, true);
        
        if (object_is(object_index, 4127))
            scr_torch_loot_light_active_update(false);
    }
    
    var _playerName = scr_actionsLogGetName(5376);
    var _targetName = scr_actionsLogGetName(target);
    var _lootColorName = scr_actionsLogGetName(_loot_object);
    
    if (_target == target)
        scr_actionsLog("throw", [_playerName, _lootColorName]);
    else
        scr_actionsLog("throwMiss", [_playerName, _lootColorName, _targetName]);
    
    if (instance_exists(_loot_object))
    {
        if (_loot_object.object_index == o_loot_salt)
        {
            with (o_player)
                scr_guiAnimation(7392);
            
            instance_destroy(_loot_object);
            scr_allturn();
        }
        else if (_loot_object.object_index == o_loot_flour)
        {
            with (o_player)
                scr_guiAnimation(15464);
            
            instance_destroy(_loot_object);
            scr_allturn();
        }
        else
        {
            with (instance_create_depth(o_player.x, o_player.y - 6.5, 0, o_throwed_loot))
            {
                _loot_object.throw_id = id;
                sprite_index = _loot_object.sprite_index;
                image_index = _loot_object.i_index;
                image_speed = 0;
                loot_object = _loot_object;
                target = _target;
                is_weapon = other.is_weapon;
                scr_rest_disable(target);
                owner = o_player.id;
                arrow = id;
                Weight = _weight;
                Material = _material;
                Balance = _balance;
                isSlingThrow = other.isSlingThrow;
                
                if (isSlingThrow)
                {
                    slingDamage = other.slingDamage;
                    slingCRT = other.slingCRT;
                }
                
                DestroyOnHit = _destroyOnHit;
                IsLiquid = _isLiquid;
                IsContainer = _isContainer;
                Category = _category;
                damage = _dmg;
                type = _type;
                is_alcohol = _is_alcohol;
                is_beverage = _is_beverage;
                scr_audio_play_at(977);
                duration_change = _duration_change;
                
                with (o_player)
                    lock_movement = true;
            }
        }
    }
}

is_cancel = false;
scr_skill_call_buff(2871, 5376);
event_user(15);
