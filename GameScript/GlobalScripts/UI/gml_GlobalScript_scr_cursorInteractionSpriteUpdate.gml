function scr_cursorInteractionSpriteInit()
{
    c_cursor_sprite = -1;
    c_cursor_priority = 0;
    c_cursor_callback = undefined;
    c_cursor_active = false;
}

function scr_cursorInteractionSpriteGeneric(arg0, arg1 = 0, arg2 = undefined)
{
    scr_cursorInteractionSpriteInit();
    c_cursor_sprite = arg0;
    c_cursor_priority = arg1;
    c_cursor_callback = arg2;
    c_cursor_active = true;
}

function scr_cursorInteractionSpriteCrime(arg0, arg1)
{
    c_cursor_crime = arg1;
    scr_cursorInteractionSpriteGeneric(arg0, 0, function(arg0)
    {
        return hasOwner ? c_cursor_crime : arg0;
    });
}

function scr_cursorInteractionSpriteEnemy()
{
    scr_cursorInteractionSpriteGeneric(2136, 10, function(arg0)
    {
        if ((keyboard_check(vk_shift) && HP >= 1) || state == "KO")
        {
            global.unit_inspect_id = id;
            return 6357;
        }
        
        var _is_npc = instance_is(self, 3804) && is_unit_o_NPC_like;
        var _is_attacking;
        
        if (object_is_ancestor(object_index, o_enemy) && !Unbreakable && (!is_neutral || is_player_enemy))
            _is_attacking = !_is_npc || is_player_enemy;
        else
            _is_attacking = false;
        
        if (_is_npc)
        {
            if (_is_attacking || global.attack_mode_on)
            {
                if (abs(diss) < 25)
                    return scr_cursor_sprite_attack(arg0);
            }
            else if (scr_npc_dialogue_is_available(id))
            {
                return 2151;
            }
        }
        else if (global.attack_mode_on)
        {
            _is_attacking = true;
        }
        
        return _is_attacking ? scr_cursor_sprite_attack(arg0) : arg0;
    });
}

function scr_cursorInteractionSpriteInteractive(arg0 = 2124, arg1 = false)
{
    c_cursor_check_execute = arg1;
    scr_cursorInteractionSpriteGeneric(arg0, 0, function(arg0)
    {
        if (is_execute && c_cursor_check_execute)
            return 2136;
        
        if (instance_is(self, 5285) && can_broke && global.attack_mode_on)
            return scr_cursor_sprite_attack(arg0);
        
        return arg0;
    });
}

function scr_cursorInteractionSpriteTrap()
{
    scr_cursorInteractionSpriteGeneric(2136, 0, function(arg0)
    {
        return (locate && !is_disarm) ? 2124 : arg0;
    });
}

function scr_cursorInteractionSpriteDoor(arg0 = 2125, arg1 = 11507)
{
    c_cursor_crime = arg1;
    scr_cursorInteractionSpriteGeneric(arg0, 0, function(arg0)
    {
        if (instance_is(self, 7042) && can_broke && global.attack_mode_on)
            return scr_cursor_sprite_attack(2137);
        
        if (is_lock)
        {
            if (is_crime_door)
                return is_visisble_lock ? 16462 : 11507;
            
            if (is_visisble_lock)
                return 2127;
        }
        
        return is_crime_door ? c_cursor_crime : arg0;
    });
}

function scr_cursorInteractionSpriteCollectible()
{
    scr_cursorInteractionSpriteGeneric(2143, -10, function(arg0)
    {
        var _ctx = instance_is(self, 6838) ? owner : id;
        
        with (_ctx)
        {
            if (scr_inv_atr("HasOwner") == UnknownEnum.Value_1)
                return 8078;
            
            return can_take ? arg0 : 6357;
        }
    });
}

function scr_cursorInteractionSpriteContainer(arg0 = true)
{
    c_cursor_check_execute = arg0;
    scr_cursorInteractionSpriteGeneric(2136, 0, function(arg0)
    {
        if (is_visisble_lock && is_lock)
            return hasOwner ? 16462 : 2127;
        
        if (global.attack_mode_on && can_broke)
            return scr_cursor_sprite_attack(arg0);
        
        if (c_cursor_check_execute && !is_execute)
            return hasOwner ? 6555 : 2129;
        
        return hasOwner ? 11178 : 2130;
    });
}

function scr_cursorInteractionSpriteDestructibleStuff()
{
    scr_cursorInteractionSpriteGeneric(2136, 0, function(arg0)
    {
        return scr_cursor_sprite_attack(arg0);
    });
}

function scr_cursorInteractionSpriteTorch(arg0 = 2124)
{
    scr_cursorInteractionSpriteGeneric(2124, 0, function(arg0)
    {
        return (is_execute != -1) ? 2143 : arg0;
    });
}

function scr_cursorInteractionSpritePickaxe(arg0 = 2124)
{
    scr_cursorInteractionSpriteGeneric(2124, 0, function(arg0)
    {
        var _pickaxe = scr_player_equipped_get("Pickaxe");
        return instance_exists(_pickaxe) ? 9774 : arg0;
    });
}

function scr_cursor_interaction_sprite_enable(arg0)
{
    c_cursor_active = arg0;
}

function scr_cursor_sprite_attack(arg0)
{
    if (instance_is(self, 5285) && !can_broke)
        return arg0;
    
    var _weapon_sprite = 2137;
    var _weapon_sprite_crime = 16321;
    
    with (o_player)
    {
        var _predicate = false;
        var _ctx = other.id;
        
        if (instance_is(_ctx, 3959) && _ctx.animation_state == "sleep")
            _predicate = scr_tile_distance(id, _ctx) <= range;
        else
            _predicate = scr_can_interract(_ctx, range, 1);
        
        if (!_predicate)
            continue;
        
        if (scr_is_weapon_type_shooting())
        {
            if (scr_check_hand_slot(4777, "arrow"))
            {
                _weapon_sprite = 5185;
                _weapon_sprite_crime = 2457;
            }
            else if (scr_check_hand_slot(4777, "sling_ammo"))
            {
                _weapon_sprite = 15363;
                _weapon_sprite_crime = 6296;
            }
        }
        
        if (scr_crossbow_is_armed())
        {
            _weapon_sprite = 2146;
            _weapon_sprite_crime = 14979;
        }
        else
        {
            if (scr_check_hand_slot(4777, "bolt"))
            {
                _weapon_sprite = 2147;
                _weapon_sprite_crime = _weapon_sprite;
            }
            
            scr_cursor_sprite_update_quiver_ammo_swap();
        }
    }
    
    if ((instance_is(self, 3804) && is_unit_o_NPC_like) || (instance_is(self, 9436) && is_crime_door))
        return _weapon_sprite_crime;
    
    return _weapon_sprite;
}

function scr_cursor_sprite_update_quiver_ammo_swap()
{
    with (o_inv_quiver_parent)
    {
        if (!equipped || ds_map_empty(slot_data))
            continue;
        
        var _loot_list = ds_map_find_value(data, "lootList");
        var _item = ds_list_find_value(_loot_list, 0);
        
        if (!__is_undefined(_item))
        {
            var _sprite = ds_map_find_value(slot_data, ds_list_find_value(_item, 0));
            var _ammo_button_visible = scr_check_ammunition_type();
            
            with (o_floor_target)
            {
                cursorFeather = _sprite[1];
                cursorFeatherButtonVisible = _ammo_button_visible;
                
                if (global.ammocount == 1 && _ammo_button_visible)
                    ammo_stack = ds_list_find_value(_item, 6);
            }
        }
    }
}

function scr_cursor_sprite_is_present(arg0)
{
    with (arg0)
        return variable_instance_exists(id, "c_cursor_active") && c_cursor_active;
    
    return false;
}

function scr_cursor_get_sprite(arg0, arg1 = undefined)
{
    with (arg0)
    {
        if (scr_cursor_sprite_is_present(id))
        {
            if (is_method(c_cursor_callback))
            {
                var _sprite = c_cursor_callback(c_cursor_sprite);
                
                if (is_numeric(_sprite) && sprite_exists(_sprite))
                    return _sprite;
            }
            
            if (is_numeric(c_cursor_sprite) && sprite_exists(c_cursor_sprite))
            {
                var _sprite = c_cursor_sprite;
                return _sprite;
            }
        }
    }
    
    return arg1;
}

global.__g_collision_list = __dsDebuggerListCreate();

function scr_cursorInteractionSpriteUpdate()
{
    var _mouse_in_fog = scr_isInFog(mouse_x, mouse_y, false);
    var _collision_list = global.__g_collision_list;
    var _allow = is_allow_actions();
    var _force_instance_check = false;
    var _skill_cursor_instance = -4;
    var _gui_pointed = false;
    var _blocked = !instance_exists(o_player) || !global.UI_is_on || global.skill_select || scr_is_cutscene() || instance_exists(o_screenshotSaver);
    
    if (!_blocked)
    {
        with (o_gui_animation)
        {
            if (isBlockActions)
                _blocked = true;
        }
    }
    
    with (o_controller)
        cursor_pointed_instance = -4;
    
    with (o_floor_target)
    {
        cursor = 2136;
        cursorFeather = -4;
        cursorFeatherButtonVisible = false;
        global.unit_inspect_id = -4;
        
        if (_blocked)
            continue;
        
        if (!instance_exists(o_gui_animation))
        {
            var _caravanCursor = false;
            var _cameraDrag = scr_camera_drag_get();
            
            with (o_globalmap)
            {
                if (instance_exists(o_globalmap_cart_confirm_panel))
                    continue;
                
                if (mapInteractiveState == 1 || mapInteractiveState == 2)
                    _caravanCursor = true;
            }
            
            if (_cameraDrag)
            {
                cursor = 2153;
            }
            else if (_caravanCursor)
            {
                cursor = 8192;
            }
            else
            {
                with (o_invisible_skill)
                {
                    if (show)
                        other.cursor = 2131;
                }
                
                if (instance_exists(o_skill_repair_item_master) || instance_exists(o_skill_ingenuity))
                    cursor = 2152;
            }
            
            if (cursor == 2136)
            {
                var _count = collision_point_list(global.guiMouseX, global.guiMouseY, c_GUI, false, false, _collision_list, false);
                var _target = -4;
                var _priority = -infinity;
                
                for (var i = 0; i < _count; i++)
                {
                    var _instance = ds_list_find_value(_collision_list, i);
                    
                    if (instance_exists(_instance))
                    {
                        _gui_pointed = true;
                        
                        if (scr_cursor_sprite_is_present(_instance) && _instance.c_cursor_priority > _priority)
                        {
                            _priority = _instance.c_cursor_priority;
                            _target = _instance;
                        }
                    }
                }
                
                __dsDebuggerListClear(_collision_list);
                
                if (instance_exists(_target))
                    cursor = scr_cursor_get_sprite(_target, cursor);
                
                if (_gui_pointed)
                    exit;
            }
        }
        
        if (_mouse_in_fog)
            continue;
        
        if (global.skill_activate)
        {
            if (cursor == 2136)
            {
                with (o_skill)
                {
                    if (is_activate)
                    {
                        _force_instance_check = true;
                        _skill_cursor_instance = id;
                    }
                }
            }
        }
        
        if (cursor == 2136 || _force_instance_check)
        {
            var _target = -4;
            var _priority_max = -infinity;
            var _distance_max = infinity;
            var _mouse_x = mouse_x;
            var _mouse_y = mouse_y;
            var _pointable_instance = -4;
            var _pointable_distance = infinity;
            var _objects = [4100, 3422, 7036, 5285, 3805, 5376, 4575, 7044, 7320, 5289, 7931, 1783, 6837];
            var _count = array_length(_objects);
            var i = _count - 1;
            
            while (i >= 0)
            {
                var _object_index = _objects[i];
                
                if (_object_index == 4100 && (global.pickOnlyHighlighted || (!_allow && o_player.in_battle)))
                {
                }
                else if (_object_index == 3805 && !_force_instance_check)
                {
                    if (!_allow && o_player.in_battle)
                    {
                    }
                    else
                    {
                        with (_object_index)
                        {
                            if (c_cursor_active && is_visible(id) && point_in_rectangle(_mouse_x, _mouse_y, bbox_left, bbox_top, bbox_right, bbox_bottom))
                            {
                                if (c_cursor_priority == _priority_max)
                                {
                                    var _distance = point_distance(_mouse_x, _mouse_y, (bbox_left + bbox_right) * 0.5, (bbox_top + bbox_bottom) * 0.5);
                                    
                                    if (_distance > _distance_max)
                                    {
                                    }
                                    else
                                    {
                                        _distance_max = _distance;
                                    }
                                }
                                else if (c_cursor_priority > _priority_max)
                                {
                                    _priority_max = c_cursor_priority;
                                    _target = id;
                                }
                            }
                        }
                    }
                }
                else if (_object_index == 5285 && position_meeting(mouse_x, mouse_y, o_unit))
                {
                }
                else
                {
                    with (_object_index)
                    {
                        if (point_in_rectangle(_mouse_x, _mouse_y, bbox_left, bbox_top, bbox_right, bbox_bottom))
                        {
                            if (scr_cursor_sprite_is_present(id) && c_cursor_active && !_force_instance_check)
                            {
                                if ((object_is_ancestor(object_index, o_loot) && speed != 0) || (object_is_ancestor(object_index, o_door_parent) && collision_point(_mouse_x, _mouse_y, o_door_parent, true, false) != id) || (instance_is(self, 4100) && (instance_is(_target, 3804) || instance_is(_pointable_instance, 3804))))
                                {
                                }
                                else if (object_is_ancestor(object_index, o_transitions_door) || object_is_ancestor(object_index, o_trap) || object_is_ancestor(object_index, o_door_parent) || object_is_ancestor(object_index, o_stuff) || object_is_ancestor(object_index, o_container))
                                {
                                    var _foreground_unit = collision_point(_mouse_x, _mouse_y, o_unit, false, false);
                                    
                                    if (instance_exists(_foreground_unit) && _foreground_unit.depth < depth)
                                    {
                                    }
                                    else if (c_cursor_priority == _priority_max)
                                    {
                                        var _distance = point_distance(_mouse_x, _mouse_y, (bbox_left + bbox_right) * 0.5, (bbox_top + bbox_bottom) * 0.5);
                                        
                                        if (_distance > _distance_max)
                                        {
                                        }
                                        else
                                        {
                                            _distance_max = _distance;
                                        }
                                    }
                                    else if (c_cursor_priority > _priority_max)
                                    {
                                        _priority_max = c_cursor_priority;
                                        _target = id;
                                    }
                                }
                                else if (c_cursor_priority == _priority_max)
                                {
                                    var _distance = point_distance(_mouse_x, _mouse_y, (bbox_left + bbox_right) * 0.5, (bbox_top + bbox_bottom) * 0.5);
                                    
                                    if (_distance > _distance_max)
                                    {
                                    }
                                    else
                                    {
                                        _distance_max = _distance;
                                    }
                                }
                                else if (c_cursor_priority > _priority_max)
                                {
                                    _priority_max = c_cursor_priority;
                                    _target = id;
                                }
                            }
                            else if (_target == -4)
                            {
                                var _distance = point_distance(_mouse_x, _mouse_y, (bbox_left + bbox_right) * 0.5, (bbox_top + bbox_bottom) * 0.5);
                                
                                if (_distance < _pointable_distance)
                                {
                                    _pointable_instance = id;
                                    _pointable_distance = _distance;
                                }
                            }
                        }
                    }
                }
                
                i--;
            }
            
            if (instance_exists(_target))
            {
                with (o_controller)
                    cursor_pointed_instance = _target;
                
                cursor = scr_cursor_get_sprite(_target, cursor);
            }
            else if (instance_exists(_pointable_instance))
            {
                with (o_controller)
                    cursor_pointed_instance = _pointable_instance;
            }
        }
        
        if (_skill_cursor_instance != -4)
        {
            with (_skill_cursor_instance)
                event_user(9);
        }
        
        if (cursor == 2147)
            cursorIndex += 0.3;
        else if (cursor == 2136 && global.attack_mode_on)
            cursor = 2137;
    }
}

function scr_cursor_get_pointed_instance()
{
    with (o_controller)
    {
        if (instance_exists(cursor_pointed_instance))
        {
            var _sprite = cursor_pointed_instance;
            return _sprite;
        }
    }
    
    return -4;
}

function scr_cursor_get_pointed_object(arg0)
{
    with (o_controller)
    {
        if (instance_is(cursor_pointed_instance, arg0))
        {
            var _sprite = cursor_pointed_instance;
            return _sprite;
        }
    }
    
    return -4;
}

function scr_cursor_is_pointed_instance(arg0)
{
    with (o_controller)
    {
        var _sprite = instance_exists(cursor_pointed_instance) && cursor_pointed_instance == arg0;
        return _sprite;
    }
    
    return false;
}

function scr_cursor_get_pointed_unit()
{
    return scr_cursor_get_pointed_object(3804);
}

function scr_cursor_get_pointed_enemy()
{
    return scr_cursor_get_pointed_object(3805);
}

enum UnknownEnum
{
    Value_1 = 1
}
