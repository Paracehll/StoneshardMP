function scr_create_context_menu()
{
    if (variable_global_exists("__smh_scr_create_context_menu"))
    {
        if (global.__smh_scr_create_context_menu)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_create_context_menu", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (!instance_exists(o_player))
        exit;
    
    var _arg = argument[0];
    var _guiMeeting = false;
    var _context_menu = -4;
    
    if (!object_is_ancestor(object_index, c_GUI))
        _guiMeeting = position_meeting(global.guiMouseX, global.guiMouseY, c_GUI) || scr_isInFog(mouse_x, mouse_y, false);
    
    if (!_guiMeeting && !global.skill_activate && !instance_exists(o_skill_repair_item_master) && !instance_exists(o_open_book))
    {
        if ((!scr_is_cutscene() && can_press()) || _arg == "Test_Contract" || _arg == "Test_CaveTier" || _arg == "Test_CaveFractionSet" || _arg == "Test_CaveClass" || _arg == "Test_Modification")
        {
            if (is_allow_actions(true))
            {
                if (!instance_exists(o_gui_context))
                    _context_menu = scr_guiCreateContainer(global.guiBaseContainerVisible, 6739, -12900, -1000, -1000);
                else if (object_is_ancestor(object_index, o_trap) && !collision_point(mouse_x, mouse_y, o_enemy, 0, 0) && !collision_point(mouse_x, mouse_y, c_container, 0, 0) && !collision_point(mouse_x, mouse_y, o_door_parent, 0, 0))
                    _context_menu = 6739;
                else
                    return -4;
            }
        }
    }
    
    with (_context_menu)
    {
        interact_id = other.id;
        
        for (var i = 0; i < argument_count; i++)
        {
            _arg = argument[i];
            
            switch (_arg)
            {
                case "":
                    break;
                
                case "Test_Skill":
                    var _array = interact_id.skill_id_name;
                    var _length = array_length(_array);
                    
                    for (var j = 0; j < _length; j++)
                    {
                        var _skill = _array[j];
                        ds_list_add(context_name, "Test_Skill", _skill);
                        ds_list_add(context_desc, 1, 0);
                    }
                    
                    break;
                
                case "Take_Loot":
                    if (instance_exists(interact_id))
                    {
                        loot_array = [];
                        var _array = loot_array;
                        
                        with (o_loot)
                        {
                            if (place_meeting(x, y, o_buffer_target_counter))
                                array_push(_array, id);
                        }
                        
                        var _length = array_length(_array);
                        
                        if (_length > 1)
                        {
                            ds_list_add(context_name, "Take All", ds_list_find_value(global.context_menu, 42));
                            ds_list_add(context_desc, 1, 0);
                        }
                        
                        for (var j = 0; j < _length; j++)
                        {
                            var _loot = _array[j];
                            var _str = scr_loot_name(_loot);
                            var _action_text = ds_list_find_value(global.context_menu, 43);
                            
                            with (_loot)
                            {
                                if (!can_take)
                                    _action_text = ds_list_find_value(global.context_menu, 23);
                            }
                            
                            ds_list_add(context_name, "Take_Loot", _action_text + ": " + _str);
                            ds_list_add(context_desc, 1, 0);
                        }
                        
                        loot_array = _array;
                    }
                    
                    break;
                
                case "Open":
                    if (!interact_id.is_lock)
                    {
                        if (!object_is_ancestor(interact_id.object_index, o_door_parent) || !interact_id.is_execute || interact_id.image_index == 0)
                            ds_list_add(context_name, "Open", ds_list_find_value(global.context_menu, 1));
                        else
                            ds_list_add(context_name, "Open", ds_list_find_value(global.context_menu, 2));
                        
                        ds_list_add(context_desc, 1, 0);
                    }
                    
                    break;
                
                case "Change_Dummy":
                    if (object_is_ancestor(interact_id.object_index, o_dummy_parent))
                    {
                        ds_list_add(context_name, "Change_Dummy", ds_list_find_value(global.context_menu, 102));
                        ds_list_add(context_desc, 1, 0);
                    }
                    
                    break;
                
                case "Move_Dummy":
                    if (object_is_ancestor(interact_id.object_index, o_dummy_parent))
                    {
                        if (!instance_exists(o_aoe_target))
                            instance_create_depth(interact_id.x, interact_id.y, 0, o_aoe_target);
                        
                        ds_list_add(context_name, "Move_Dummy", ds_list_find_value(global.context_menu, 27));
                        ds_list_add(context_desc, 1, 0);
                    }
                    
                    break;
                
                case "Enter_Well":
                    if (interact_id.image_index == 0)
                    {
                        ds_list_add(context_name, "Enter_Well", ds_list_find_value(global.context_menu, 93));
                        
                        if (instance_exists(o_inv_rope))
                            ds_list_add(context_desc, 1, 0);
                        else
                            ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 91));
                    }
                    else
                    {
                        ds_list_add(context_name, "Enter_Well", ds_list_find_value(global.context_menu, 92));
                        ds_list_add(context_desc, 1, 0);
                    }
                    
                    break;
                
                case "Surrender":
                    var _owner = scr_glmap_getOwnerLocation();
                    var _faction = scr_globaltile_get("Fraction", _owner.x, _owner.y);
                    
                    if (object_is_ancestor(interact_id.object_index, o_npc_guard) && scr_globalFraction(_faction, "Crime Status") > 0 && scr_villagePunishIsAllowedRoom())
                    {
                        var _jail = scr_is_jail();
                        
                        if (_jail != -4)
                        {
                            ds_list_add(context_name, "Surrender", ds_list_find_value(global.context_menu, 88));
                            ds_list_add(context_desc, 1, 0);
                        }
                    }
                    
                    break;
                
                case "Load_Ammo":
                    var _isCrossbow = false;
                    
                    if (!is_player(interact_id.id))
                        _isCrossbow = interact_id.isCrossbow && interact_id.equipped;
                    else
                        _isCrossbow = interact_id.isCrossbowman;
                    
                    if (_isCrossbow && ds_list_empty(o_player.lock_items))
                    {
                        if (scr_is_weapon_type_shooting() && scr_crossbow_is_armed() == 0 && (scr_check_hand_slot(4780, "bolt") || scr_check_hand_slot(4778, "bolt")))
                        {
                            ds_list_add(context_name, "Load_Ammo", ds_list_find_value(global.context_menu, 80));
                            ds_list_add(context_desc, 1, 0);
                        }
                        else if (scr_crossbow_is_armed() == 1)
                        {
                            ds_list_add(context_name, "Unload_Ammo", ds_list_find_value(global.context_menu, 84));
                            ds_list_add(context_desc, 1, 0);
                        }
                    }
                    
                    break;
                
                case "Switch_Ammo":
                    if (object_is_ancestor(interact_id.object_index, o_inv_quiver_parent) && interact_id.equipped)
                    {
                        var _loot = ds_map_find_value(interact_id.data, "lootList");
                        
                        if (ds_list_size(_loot) > 1 && !interact_id.is_open && ds_list_empty(o_player.lock_items))
                        {
                            if (scr_check_ammunition_type(interact_id.id))
                            {
                                ds_list_add(context_name, "Switch_Ammo", ds_list_find_value(global.context_menu, 81));
                                ds_list_add(context_desc, 1, 0);
                            }
                        }
                    }
                    
                    break;
                
                case "Dig":
                    ds_list_add(context_name, "Dig", ds_list_find_value(global.context_menu, 78));
                    ds_list_add(context_desc, 1, 0);
                    break;
                
                case "Flay":
                    if (interact_id.object_index != o_inv_slot)
                    {
                        if (!instance_exists(o_stash_inventory_right) || scr_caravanPositionGetDistance() == 0)
                        {
                            if (array_length(interact_id.loot_array) != 0)
                            {
                                ds_list_add(context_name, "Flay", interact_id.flay_text);
                                ds_list_add(context_desc, 1, 0);
                            }
                        }
                    }
                    
                    break;
                
                case "Fire":
                    if (!interact_id.is_fire)
                        ds_list_add(context_name, "Fire", ds_list_find_value(global.context_menu, 71));
                    else
                        ds_list_add(context_name, "Fire", ds_list_find_value(global.context_menu, 72));
                    
                    ds_list_add(context_desc, 1, 0);
                    break;
                
                case "Cook":
                    ds_list_add(context_name, "Cook", ds_list_find_value(global.context_menu, 73));
                    
                    if (interact_id.is_fire)
                        ds_list_add(context_desc, 1, 0);
                    else
                        ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 74));
                    
                    break;
                
                case "Sleep":
                    ds_list_add(context_name, "Sleep", ds_list_find_value(global.context_menu, 67));
                    
                    if (object_is_ancestor(interact_id.object_index, c_bed_sleep_jail))
                    {
                        var _owner = scr_glmap_getOwnerLocation();
                        var _faction = scr_globaltile_get("Fraction", _owner.x, _owner.y);
                        
                        if (!scr_globaltile_get("playerInJailTime", _owner.x, _owner.y))
                            ds_list_add(context_desc, 0, 0);
                        else
                            ds_list_add(context_desc, 1, 0);
                    }
                    else
                    {
                        var _state = scr_bed_get_state(interact_id.id);
                        
                        switch (_state)
                        {
                            case 0:
                                ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 76));
                                break;
                            
                            case 1:
                                ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 95));
                                break;
                            
                            case 2:
                                ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 96));
                                break;
                            
                            case 3:
                                ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 68));
                                break;
                            
                            case 4:
                                ds_list_add(context_desc, 1, 0);
                                break;
                        }
                    }
                    
                    break;
                
                case "Trade":
                    var _can_trade = false;
                    
                    with (interact_id)
                        _can_trade = is_neutral && !is_sleeping && can_talk && id_name != "" && !instance_exists(o_db_crime) && can_trade_array[time_period] && ds_list_empty(lock_turn);
                    
                    if (_can_trade)
                    {
                        ds_list_add(context_name, "Trade", ds_list_find_value(global.context_menu, 39));
                        ds_list_add(context_desc, 1, 0);
                    }
                    
                    break;
                
                case "Throw":
                case "Throw_Sling":
                case "Throw_Fire_Torch":
                    if (!instance_exists(o_container_parent) && !instance_exists(o_stash_inventory) && !instance_exists(o_trade_inventory) && !instance_exists(o_craftingMenu) && ds_list_empty(o_player.lock_items) && interact_id.can_pick)
                    {
                        if (!interact_id.can_pick)
                        {
                            break;
                        }
                        else if (object_is_ancestor(interact_id.object_index, o_inv_slot_parent) && !interact_id.create_loot)
                        {
                            break;
                        }
                        else if (interact_id.equipped && (ds_map_find_value(interact_id.data, "is_cursed") || interact_id.equipped_id.wound_block))
                        {
                            break;
                        }
                        else if (_arg == "Throw_Sling")
                        {
                            if (!scr_is_weapon_type_any_hand("sling") || !interact_id.sling_ammo)
                            {
                                break;
                            }
                            else
                            {
                                ds_list_add(context_name, "Throw_Sling", ds_list_find_value(global.context_menu, 118));
                                
                                if (instance_exists(o_controller) && o_controller.can_fight == false)
                                    ds_list_add(context_desc, 0, 0);
                                else if (!instance_exists(o_db_shackles) && ((object_is_ancestor(interact_id.object_index, o_inv_slot_parent) && interact_id.can_remove) || (object_is_ancestor(interact_id.object_index, o_inv_weapon_slot) && interact_id.children.can_remove)))
                                    ds_list_add(context_desc, 1, 0);
                                else
                                    ds_list_add(context_desc, 0, "");
                                
                                break;
                            }
                        }
                        else if (_arg == "Throw_Fire_Torch")
                        {
                            var _is_torch = false;
                            
                            with (interact_id)
                                _is_torch = object_index == o_inv_torch && !(ds_map_find_value(data, "is_fire") == true) && ds_map_find_value(data, "Duration") > 0;
                            
                            if (!_is_torch)
                            {
                                break;
                            }
                            else
                            {
                                ds_list_add(context_name, "Throw_Fire_Torch", ds_list_find_value(global.context_menu, 126));
                                
                                if (instance_exists(o_controller) && o_controller.can_fight == false)
                                    ds_list_add(context_desc, 0, 0);
                                else if (!instance_exists(o_db_shackles) && ((object_is_ancestor(interact_id.object_index, o_inv_slot_parent) && interact_id.can_remove) || (object_is_ancestor(interact_id.object_index, o_inv_weapon_slot) && interact_id.children.can_remove)))
                                    ds_list_add(context_desc, 1, 0);
                                else
                                    ds_list_add(context_desc, 0, "");
                                
                                break;
                            }
                        }
                        else
                        {
                            ds_list_add(context_name, "Throw", ds_list_find_value(global.context_menu, 34));
                            
                            if (instance_exists(o_controller) && o_controller.can_fight == false)
                                ds_list_add(context_desc, 0, 0);
                            else if (!instance_exists(o_db_shackles) && ((object_is_ancestor(interact_id.object_index, o_inv_slot_parent) && interact_id.can_remove) || (object_is_ancestor(interact_id.object_index, o_inv_weapon_slot) && interact_id.children.can_remove)))
                                ds_list_add(context_desc, 1, 0);
                            else
                                ds_list_add(context_desc, 0, "");
                            
                            break;
                        }
                    }
                    else
                    {
                        break;
                    }
                
                case "Drink":
                    ds_list_add(context_name, "Drink", ds_list_find_value(global.context_menu, 44));
                    ds_list_add(context_desc, 1, 0);
                    break;
                
                case "Fill_Flask":
                    ds_list_add(context_name, "Fill_Flask", ds_list_find_value(global.context_menu, 45));
                    ds_list_add(context_desc, 1, 0);
                    break;
                
                case "Attack":
                    if (!interact_id.Unbreakable)
                    {
                        ds_list_add(context_name, "Attack", ds_list_find_value(global.context_menu, 3));
                        ds_list_add(context_desc, 1, 0);
                    }
                    
                    break;
                
                case "Explore":
                    ds_list_add(context_name, "Explore", ds_list_find_value(global.context_menu, 28));
                    ds_list_add(context_desc, 1, 0);
                    break;
                
                case "Take_Apart":
                    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open && !instance_exists(o_trade_inventory))
                    {
                        var _id = interact_id;
                        
                        if (!instance_is(_id, 4769))
                        {
                            _id = interact_id.children;
                            break;
                        }
                        else
                        {
                            if (instance_exists(_id) && !_id.equipped && ds_map_find_value(_id.data, "Metatype") == "Armor")
                            {
                                if (_id.type != "shield" && _id.type != "Ring" && _id.type != "Amulet" && _id.identified)
                                {
                                    ds_list_add(context_name, "Take_Apart", ds_list_find_value(global.context_menu, 100));
                                    
                                    if (ds_map_find_value(_id.data, "is_cursed"))
                                        ds_list_add(context_desc, 0, ds_list_find_value(global.other_hover, 71));
                                    else
                                        ds_list_add(context_desc, 1, 0);
                                }
                            }
                            
                            break;
                        }
                    }
                    else
                    {
                        break;
                    }
                
                case "Replace":
                    if (!instance_exists(o_container_parent) && !instance_exists(o_stash_inventory) && !instance_exists(o_craftingMenu))
                    {
                        break;
                    }
                    else if (instance_exists(o_trade_inventory))
                    {
                        break;
                    }
                    else if (!interact_id.can_pick)
                    {
                        break;
                    }
                    else
                    {
                        ds_list_add(context_name, "Replace", ds_list_find_value(global.context_menu, 27));
                        var _id = interact_id;
                        var _owner = _id.owner;
                        var _left_container = scr_inventory_get_left_current();
                        var _right_container = scr_inventory_get_right_current();
                        var _target_container_array = -1;
                        _target_container_array = (_owner == _left_container) ? scr_inventory_get_right_all() : scr_inventory_get_left_all();
                        var _length = array_length(_target_container_array);
                        var _can_replace = false;
                        var _free_space_exist = false;
                        var j = 0;
                        
                        while (j < _length)
                        {
                            var _container = _target_container_array[j];
                            
                            if (!scr_can_replace_item(_id, _container, true))
                            {
                                j++;
                            }
                            else if (!scr_backpack_is_empty(_id, _container))
                            {
                                break;
                            }
                            else
                            {
                                _can_replace = true;
                                _free_space_exist = scr_inventory_get_cell_free(_container, _id) != -4;
                                
                                if (!_free_space_exist && _id.can_stack)
                                {
                                    var _stack_limit = _id.stack_limit;
                                    var _item_id = object_get_name(_id.object_index);
                                    
                                    if (_id.object_index != o_inv_caravan_fodder)
                                    {
                                        with (c_inv_moneybag)
                                        {
                                            if (owner != _owner)
                                            {
                                                var _loot_list = ds_map_find_value(data, "lootList");
                                                _size = ds_list_size(_loot_list);
                                                var k = 0;
                                                
                                                while (k < _size)
                                                {
                                                    var _loot = ds_list_find_value(_loot_list, k);
                                                    var _id_name = ds_list_find_value(_loot, 0);
                                                    
                                                    if (_id_name == _item_id)
                                                    {
                                                        var _stack = ds_list_find_value(_loot, 6);
                                                        
                                                        if (_stack < _stack_limit)
                                                        {
                                                            _free_space_exist = true;
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            k++;
                                                        }
                                                    }
                                                    else
                                                    {
                                                        k++;
                                                    }
                                                }
                                                
                                                if (_free_space_exist)
                                                {
                                                }
                                            }
                                        }
                                        
                                        if (!_free_space_exist)
                                        {
                                            with (c_inv_moneybag)
                                            {
                                                var _loot_list = ds_map_find_value(data, "lootList");
                                                
                                                if (scr_inv_container_add(_id, _loot_list, false, false) != -4)
                                                    _free_space_exist = true;
                                            }
                                        }
                                    }
                                    
                                    if (!_free_space_exist)
                                    {
                                        with (_id.object_index)
                                        {
                                            if (owner != _owner && stack < stack_limit)
                                                _free_space_exist = true;
                                        }
                                    }
                                }
                                
                                if (_free_space_exist)
                                    break;
                                else
                                    j++;
                            }
                        }
                        
                        if (!_can_replace)
                        {
                            ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 70));
                        }
                        else
                        {
                            var _equipped_id = interact_id.equipped_id;
                            
                            if (_equipped_id && _equipped_id.is_lock)
                                ds_list_add(context_desc, 0, ds_list_find_value(global.other_hover, 17));
                            else if (_equipped_id && _equipped_id.wound_block)
                                ds_list_add(context_desc, 0, ds_list_find_value(global.other_hover, 51));
                            else if (_free_space_exist)
                                ds_list_add(context_desc, 1, 0);
                            else
                                ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 48));
                        }
                        
                        break;
                    }
                
                case "Stack":
                    if (interact_id.can_merge)
                    {
                        if (instance_exists(o_trade_inventory) && instance_exists(o_stash_inventory))
                        {
                            break;
                        }
                        else if (object_is_ancestor(interact_id.object_index, o_inv_dish_with_plates) && interact_id.i_index != 0)
                        {
                            break;
                        }
                        else if (object_is_ancestor(interact_id.object_index, o_inv_bag_parent))
                        {
                            var _list = ds_map_find_value(interact_id.data, "lootList");
                            
                            if (!__is_undefined(_list))
                            {
                                _size = ds_list_size(_list);
                                
                                if (!_size || interact_id.is_open)
                                {
                                    break;
                                }
                                else
                                {
                                    var _has_owner;
                                    
                                    with (interact_id)
                                        _has_owner = scr_inv_atr("HasOwner");
                                    
                                    if ((_has_owner != UnknownEnum.Value_1 && _has_owner != UnknownEnum.Value_2) || instance_is(interact_id, 9041))
                                    {
                                        var _text = ds_list_find_value(global.context_menu, 26);
                                        var _is_beverage = ds_list_find_index(interact_id.category, "beverage") >= 0;
                                        var _is_alcohol = ds_list_find_index(interact_id.category, "alcohol") >= 0;
                                        
                                        if (_is_alcohol || _is_beverage)
                                            _text = ds_list_find_value(global.context_menu, 116);
                                        
                                        ds_list_add(context_name, "Stack", _text);
                                        ds_list_add(context_desc, 1, 0);
                                    }
                                    
                                    break;
                                }
                            }
                            else
                            {
                                var _has_owner;
                                
                                with (interact_id)
                                    _has_owner = scr_inv_atr("HasOwner");
                                
                                if ((_has_owner != UnknownEnum.Value_1 && _has_owner != UnknownEnum.Value_2) || instance_is(interact_id, 9041))
                                {
                                    var _text = ds_list_find_value(global.context_menu, 26);
                                    var _is_beverage = ds_list_find_index(interact_id.category, "beverage") >= 0;
                                    var _is_alcohol = ds_list_find_index(interact_id.category, "alcohol") >= 0;
                                    
                                    if (_is_alcohol || _is_beverage)
                                        _text = ds_list_find_value(global.context_menu, 116);
                                    
                                    ds_list_add(context_name, "Stack", _text);
                                    ds_list_add(context_desc, 1, 0);
                                }
                                
                                break;
                            }
                        }
                        else
                        {
                            var _has_owner;
                            
                            with (interact_id)
                                _has_owner = scr_inv_atr("HasOwner");
                            
                            if ((_has_owner != UnknownEnum.Value_1 && _has_owner != UnknownEnum.Value_2) || instance_is(interact_id, 9041))
                            {
                                var _text = ds_list_find_value(global.context_menu, 26);
                                var _is_beverage = ds_list_find_index(interact_id.category, "beverage") >= 0;
                                var _is_alcohol = ds_list_find_index(interact_id.category, "alcohol") >= 0;
                                
                                if (_is_alcohol || _is_beverage)
                                    _text = ds_list_find_value(global.context_menu, 116);
                                
                                ds_list_add(context_name, "Stack", _text);
                                ds_list_add(context_desc, 1, 0);
                            }
                            
                            break;
                        }
                    }
                    else
                    {
                        break;
                    }
                
                case "Open_Bag":
                    ds_list_add(context_name, "Open_Bag", ds_list_find_value(global.context_menu, 69));
                    ds_list_add(context_desc, 1, 0);
                    break;
                
                case "Toggle_Visor":
                    var _target = interact_id;
                    
                    if (is_player(_target))
                    {
                        with (o_inv_head)
                            _target = children;
                    }
                    
                    if (!instance_exists(_target))
                    {
                        break;
                    }
                    else
                    {
                        if (_target.equipped && _target.visorSwitch != "")
                        {
                            if (_target.i_index_shift)
                                ds_list_add(context_name, "Toggle_Visor", ds_list_find_value(global.context_menu, 121));
                            else
                                ds_list_add(context_name, "Toggle_Visor", ds_list_find_value(global.context_menu, 120));
                            
                            ds_list_add(context_desc, 1, 0);
                        }
                        
                        break;
                    }
                
                case "Exit":
                    ds_list_add(context_name, "Exit", interact_id.exit_text);
                    ds_list_add(context_desc, 1, 0);
                    break;
                
                case "Eat":
                    if (interact_id.is_eat)
                    {
                        ds_list_add(context_name, "Eat", ds_list_find_value(global.context_menu, 9));
                        ds_list_add(context_desc, 1, 0);
                    }
                    
                    break;
                
                case "Swap":
                    if (other.is_neutral && other.state != "idle" && scr_tile_distance(other.id, 5376) <= 1)
                    {
                        var _is_quest = false;
                        
                        with (other.id)
                        {
                            if (object_is_ancestor(object_index, o_simple_NPC) || object_index == o_verren_brynn)
                                _is_quest = true;
                            else if (object_index == o_npc_lowcrey && scr_npc_enchanter_recipeManticore_on_street_check_walking())
                                _is_quest = true;
                        }
                        
                        var _can_swap = (other.state != "work" && other.state != "jailed") || (other.swap_when_is_life && other.is_life) || scr_tile_distance(other.id, other.target) > 2;
                        
                        if (!_is_quest && _can_swap && other.state != "talk")
                        {
                            ds_list_add(context_name, "Swap", ds_list_find_value(global.context_menu, 65));
                            ds_list_add(context_desc, 1, 0);
                        }
                    }
                    
                    break;
                
                case "Split_Stack":
                    if (other.can_pick && ((other.can_stack && other.stack > 1) || (other.can_split && other.charge > 1)))
                    {
                        ds_list_add(context_name, "Split_Stack", ds_list_find_value(global.context_menu, 54));
                        ds_list_add(context_desc, 1, 0);
                    }
                    
                    break;
                
                case "Hack":
                    if (interact_id.is_lock)
                    {
                        if (object_is(interact_id.object_index, 5289) && interact_id.LVL == 100)
                        {
                            break;
                        }
                        else
                        {
                            ds_list_add(context_name, "Hack", ds_list_find_value(global.context_menu, 128));
                            
                            if (!interact_id.isQuest && !instance_exists(o_db_crowbar))
                            {
                                if (scr_instance_exists_item(5234, "count", false, UnknownEnum.Value_8))
                                    ds_list_add(context_desc, 1, 0);
                                else
                                    ds_list_add(context_desc, 0, ds_list_find_value(global.other_hover, 90));
                            }
                            else
                            {
                                ds_list_add(context_desc, 0, 0);
                            }
                            
                            break;
                        }
                    }
                    else
                    {
                        break;
                    }
                
                case "Hack_Lockpick":
                    if (interact_id.is_lock)
                    {
                        if (object_is(interact_id.object_index, 5289) && interact_id.LVL == 100)
                        {
                            break;
                        }
                        else
                        {
                            ds_list_add(context_name, "Hack_Lockpick", ds_list_find_value(global.context_menu, 127));
                            
                            if (!interact_id.isQuest)
                            {
                                if (scr_instance_exists_item(5236, "count", false, UnknownEnum.Value_8))
                                    ds_list_add(context_desc, 1, 0);
                                else
                                    ds_list_add(context_desc, 0, ds_list_find_value(global.other_hover, 10));
                            }
                            else
                            {
                                ds_list_add(context_desc, 0, 0);
                            }
                            
                            break;
                        }
                    }
                    else
                    {
                        break;
                    }
                
                case "Hack_Tinker":
                    ds_list_add(context_name, "Hack_Tinker", ds_list_find_value(global.context_menu, 112));
                    
                    if (instance_exists(o_db_crowbar))
                        ds_list_add(context_desc, 0, 0);
                    else if (scr_instance_exists_item(5234, "count", false, UnknownEnum.Value_8))
                        ds_list_add(context_desc, 1, 0);
                    else
                        ds_list_add(context_desc, 0, ds_list_find_value(global.other_hover, 72));
                    
                    break;
                
                case "Break":
                    if (interact_id.can_broke)
                    {
                        ds_list_add(context_name, "Break", ds_list_find_value(global.context_menu, 5));
                        ds_list_add(context_desc, 1, 0);
                    }
                    
                    break;
                
                case "Destroy":
                    ds_list_add(context_name, "Destroy", ds_list_find_value(global.context_menu, 46));
                    ds_list_add(context_desc, 1, 0);
                    break;
                
                case "Destroy_Boulder":
                    ds_list_add(context_name, "Destroy_Boulder", ds_list_find_value(global.context_menu, 75));
                    ds_list_add(context_desc, 1, 0);
                    break;
                
                case "Destroy_Entity":
                    if (object_is_ancestor(other.object_index, o_summoned_entity) && is_player(other.owner))
                    {
                        ds_list_add(context_name, "Destroy_Entity", ds_list_find_value(global.context_menu, 117));
                        ds_list_add(context_desc, 1, 0);
                    }
                    
                    break;
                
                case "Destroy_All_Boulder":
                    var _can_destroy = false;
                    var _count = 0;
                    
                    with (o_runic_boulder)
                    {
                        if (is_player(owner))
                        {
                            _count++;
                            
                            if (_count >= 2)
                                _can_destroy = true;
                        }
                    }
                    
                    if (_can_destroy)
                    {
                        with (o_enemy)
                        {
                            if (state == "attack")
                                _can_destroy = false;
                        }
                    }
                    
                    if (_can_destroy)
                    {
                        ds_list_add(context_name, "Destroy_All_Boulder", ds_list_find_value(global.context_menu, 113));
                        ds_list_add(context_desc, 1, 0);
                    }
                    
                    break;
                
                case "Ritual":
                    ds_list_add(context_name, "Ritual", ds_list_find_value(global.context_menu, 47));
                    ds_list_add(context_desc, 1, 0);
                    break;
                
                case "Pick Up":
                    ds_list_add(context_name, "Pick Up", ds_list_find_value(global.context_menu, 87));
                    ds_list_add(context_desc, 1, 0);
                    break;
                
                case "Take Bed":
                    ds_list_add(context_name, "Take Bed", ds_list_find_value(global.context_menu, 87));
                    ds_list_add(context_desc, 1, 0);
                    break;
                
                case "Take_Trap":
                    ds_list_add(context_name, "Take_Trap", ds_list_find_value(global.context_menu, 7));
                    ds_list_add(context_desc, 1, 0);
                    break;
                
                case "Set_Trap":
                    ds_list_add(context_name, "Set_Trap", ds_list_find_value(global.context_menu, 86));
                    ds_list_add(context_desc, 1, 0);
                    break;
                
                case "Douse":
                    if (object_is_ancestor(interact_id.object_index, o_inv_bottle_water) && !instance_exists(o_stash_inventory) && !instance_exists(o_trade_inventory) && !instance_exists(o_container_parent) && !instance_exists(o_craftingMenu))
                    {
                        if (interact_id.charge == 0)
                        {
                            break;
                        }
                        else
                        {
                            ds_list_add(context_name, "Douse", ds_list_find_value(global.context_menu, 90));
                            ds_list_add(context_desc, 1, 0);
                            break;
                        }
                    }
                    else
                    {
                        break;
                    }
                
                case "Drain":
                    if (interact_id.charge > 0 && (interact_id.is_pot || instance_is(interact_id, 987)))
                    {
                        ds_list_add(context_name, "Drain", ds_list_find_value(global.context_menu, 101));
                        ds_list_add(context_desc, 1, 0);
                    }
                    
                    break;
                
                case "Attach_to_Belt":
                    if (!interact_id.equipped && interact_id.owner == o_inventory.id && object_is(interact_id.object_index, 2043))
                    {
                        if (!ds_map_find_value(interact_id.data, "isAttached"))
                            ds_list_add(context_name, "Attach_to_Belt", ds_list_find_value(global.context_menu, 122));
                        else
                            ds_list_add(context_name, "Attach_to_Belt", ds_list_find_value(global.context_menu, 123));
                        
                        ds_list_add(context_desc, 1, 0);
                    }
                    
                    break;
                
                case "Use":
                    if (interact_id.object_index == o_inv_slot)
                    {
                        break;
                    }
                    else if (object_is_ancestor(interact_id.object_index, o_inv_consum_passive))
                    {
                        break;
                    }
                    else if (interact_id.charge == 0)
                    {
                        break;
                    }
                    else
                    {
                        if (scr_can_use_items(interact_id))
                        {
                            ds_list_add(context_name, "Use", other.use_text);
                            var _object_index = interact_id.object_index;
                            
                            if (object_is(_object_index, 2041))
                            {
                                if (interact_id.pigeon_check_enemy())
                                    ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 114));
                                else if (scr_caravanCooldownExists() || gml_Script_scr_dialogue_check_caravan_travel_blockers(false))
                                    ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 115));
                                else if (scr_caravanPositionGetDistance() == 0 || !instance_exists(o_biome_controller))
                                    ds_list_add(context_desc, 0, 0);
                                else
                                    ds_list_add(context_desc, 1, 0);
                            }
                            else if (object_is(_object_index, 1348))
                            {
                                if (scr_caravanPositionGetDistance() == 0)
                                    ds_list_add(context_desc, 1, 0);
                                else
                                    ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 130));
                            }
                            else if (object_is(_object_index, 2535))
                            {
                                if (ds_map_find_value(interact_id.data, "use_kd") == 0)
                                    ds_list_add(context_desc, 1, 0);
                                else
                                    ds_list_add(context_desc, 0, 0);
                            }
                            else
                            {
                                ds_list_add(context_desc, 1, 0);
                            }
                        }
                        else
                        {
                            ds_list_add(context_name, "Use", other.use_text);
                            ds_list_add(context_desc, 0, 0);
                        }
                        
                        break;
                    }
                
                case "Use_Fragment":
                    if (interact_id.charge == 0)
                    {
                        break;
                    }
                    else
                    {
                        if (!interact_id.is_open && object_is_ancestor(interact_id.object_index, o_inv_fragment_cloth_parent))
                        {
                            ds_list_add(context_name, "Use_Fragment", ds_list_find_value(global.context_menu, 55));
                            var _can_use = true;
                            
                            if (instance_exists(o_container_parent) && (instance_is(interact_id.owner, 4753) || instance_is(interact_id.owner, 2464)))
                                _can_use = false;
                            else if (instance_exists(o_trade_inventory) || instance_exists(o_stash_inventory) || instance_exists(o_craftingMenu))
                                _can_use = false;
                            
                            ds_list_add(context_desc, _can_use, 0);
                        }
                        
                        break;
                    }
                
                case "Play":
                    if (instance_exists(interact_id))
                    {
                        if (interact_id.equipped)
                        {
                            if (!instance_exists(o_container_parent))
                            {
                                if (!instance_exists(o_stash_inventory) && !instance_exists(o_trade_inventory))
                                {
                                    if (ds_map_find_value(interact_id.data, "idName") == "Lute")
                                    {
                                        ds_list_add(context_name, "Play", ds_list_find_value(global.context_menu, 99));
                                        ds_list_add(context_desc, 1, 0);
                                    }
                                }
                            }
                        }
                    }
                    
                    break;
                
                case "Bandage":
                    ds_list_add(context_name, "Bandage", ds_list_find_value(global.context_menu, 55));
                    
                    if (!scr_instance_exists_in_list(__asset_get_index("o_db_bleed_" + interact_id.keyMap), o_player.buffs))
                        ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 64));
                    else if (!(scr_instance_exists_item(5183, "count", false, UnknownEnum.Value_8) || scr_instance_exists_item(5182, "count", false, UnknownEnum.Value_8) || scr_instance_exists_item(1437, "count", false, UnknownEnum.Value_8) || scr_instance_exists_item(3861, "count", false, UnknownEnum.Value_8) || scr_instance_exists_item(5838, "count", false, UnknownEnum.Value_8)))
                        ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 60));
                    else
                        ds_list_add(context_desc, 1, 0);
                    
                    break;
                
                case "Salve":
                    ds_list_add(context_name, "Salve", ds_list_find_value(global.context_menu, 56));
                    
                    if (ds_map_find_value(o_player.Body_Parts_map, interact_id.keyMap) == 100)
                        ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 62));
                    else if (!scr_instance_exists_item(5186, "count", false, UnknownEnum.Value_8))
                        ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 60));
                    else
                        ds_list_add(context_desc, 1, 0);
                    
                    break;
                
                case "Splint":
                    ds_list_add(context_name, "Splint", ds_list_find_value(global.context_menu, 57));
                    var _injury = false;
                    var j = 1;
                    
                    while (j <= 3)
                    {
                        if (scr_instance_exists_in_list(__asset_get_index("o_db_inj_" + interact_id.keyMap + string(j)), o_player.buffs))
                        {
                            _injury = true;
                            break;
                        }
                        else
                        {
                            j++;
                        }
                    }
                    
                    if (!_injury)
                        ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 63));
                    else if (!scr_instance_exists_item(5178, "count", false, UnknownEnum.Value_8))
                        ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 60));
                    else
                        ds_list_add(context_desc, 1, 0);
                    
                    break;
                
                case "Operation":
                    ds_list_add(context_name, "Operation", ds_list_find_value(global.context_menu, 58));
                    
                    if (ds_map_find_value(o_player.Body_Parts_map, interact_id.keyMap) == 100)
                        ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 62));
                    else if (!scr_instance_exists_item(5179, "count", false, UnknownEnum.Value_8))
                        ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 60));
                    else
                        ds_list_add(context_desc, 1, 0);
                    
                    break;
                
                case "Use_Leeches":
                    ds_list_add(context_name, "Use_Leeches", ds_list_find_value(global.context_menu, 59));
                    var _keyMap = interact_id.keyMap;
                    
                    if (scr_instance_exists_in_list(__asset_get_index("o_db_bleed_" + _keyMap), o_player.buffs))
                        ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 61));
                    else if (!scr_instance_exists_item(5184, "count", false, UnknownEnum.Value_8))
                        ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 60));
                    else if (scr_instance_exists_in_list(__asset_get_index("o_b_leech_" + _keyMap), o_player.buffs))
                        ds_list_add(context_desc, 0, 0);
                    else
                        ds_list_add(context_desc, 1, 0);
                    
                    break;
                
                case "Use_Fleawort":
                    if (scr_instance_exists_item(5165, "count", false, UnknownEnum.Value_8))
                    {
                        ds_list_add(context_name, "Use_Fleawort", ds_list_find_value(global.context_menu, 85));
                        
                        if (ds_map_find_value(o_player.Body_Parts_map, interact_id.keyMap) == 100)
                            ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 62));
                        else
                            ds_list_add(context_desc, 1, 0);
                    }
                    
                    break;
                
                case "Drop":
                    if (interact_id.is_open)
                    {
                        break;
                    }
                    else if (instance_exists(o_stash_inventory) && instance_exists(o_trade_inventory))
                    {
                        break;
                    }
                    else
                    {
                        ds_list_add(context_name, "Drop", ds_list_find_value(global.context_menu, 13));
                        
                        if (interact_id.equipped_id != -4)
                        {
                            if (interact_id.equipped_id.is_lock)
                                ds_list_add(context_desc, 0, ds_list_find_value(global.other_hover, 17));
                            else if (interact_id.equipped_id.wound_block)
                                ds_list_add(context_desc, 0, ds_list_find_value(global.other_hover, 51));
                            else if (!interact_id.can_remove)
                                ds_list_add(context_desc, 0, "");
                            else
                                ds_list_add(context_desc, 1, 0);
                        }
                        else if (interact_id.can_pick)
                        {
                            ds_list_add(context_desc, 1, 0);
                        }
                        else
                        {
                            ds_list_add(context_desc, 0, "");
                        }
                        
                        break;
                    }
                
                case "Drop_cons":
                    if (interact_id.is_open)
                    {
                        break;
                    }
                    else if (instance_exists(o_stash_inventory) && instance_exists(o_trade_inventory))
                    {
                        break;
                    }
                    else
                    {
                        ds_list_add(context_name, "Drop", ds_list_find_value(global.context_menu, 13));
                        
                        if (interact_id.can_pick)
                            ds_list_add(context_desc, 1, 0);
                        else
                            ds_list_add(context_desc, 0, "");
                        
                        break;
                    }
                
                case "Equip":
                    if (!interact_id.can_equip || interact_id.equipped)
                    {
                        break;
                    }
                    else if (instance_exists(o_stash_inventory) && instance_exists(o_trade_inventory))
                    {
                        break;
                    }
                    else if (!instance_is(scr_inventory_get_right_current(), 4748))
                    {
                        break;
                    }
                    else
                    {
                        ds_list_add(context_name, "Equip", ds_list_find_value(global.context_menu, 15));
                        var _slot = -4;
                        var _interact_id_slot = interact_id.slot;
                        
                        with (o_inv_weapon_slot)
                        {
                            if (slot == _interact_id_slot)
                            {
                                if (!is_lock && !wound_block)
                                    _slot = id;
                            }
                        }
                        
                        if (!_slot)
                        {
                            with (o_inv_weapon_slot)
                            {
                                if (slot == _interact_id_slot)
                                    _slot = id;
                            }
                        }
                        
                        if (_slot > 0 && _slot.is_lock)
                            ds_list_add(context_desc, 0, ds_list_find_value(global.other_hover, 18));
                        else if (_slot > 0 && _slot.wound_block)
                            ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 89));
                        else if ((object_is_ancestor(interact_id.object_index, o_inv_bolts_parent) || object_is_ancestor(interact_id.object_index, o_inv_bolt_quiver_parent)) && !_slot)
                            ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 83));
                        else if ((object_is_ancestor(interact_id.object_index, o_inv_sling_ammo_parent) || object_is_ancestor(interact_id.object_index, o_inv_sling_ammo_quiver_parent)) && !_slot)
                            ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 119));
                        else if ((object_is_ancestor(interact_id.object_index, o_inv_arrows_parent) || object_is_ancestor(interact_id.object_index, o_inv_quiver_parent)) && !_slot)
                            ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 82));
                        else if (_slot.children > 0 && (!_slot.children.can_remove || !scr_backpack_is_empty(_slot.children, o_inventory.id)))
                            ds_list_add(context_desc, 0, "");
                        else
                            ds_list_add(context_desc, 1, 0);
                        
                        break;
                    }
                
                case "Remove":
                    if (interact_id.equipped_id != -4)
                    {
                        ds_list_add(context_name, "Remove", ds_list_find_value(global.context_menu, 17));
                        
                        if (interact_id.equipped_id.is_lock)
                            ds_list_add(context_desc, 0, ds_list_find_value(global.other_hover, 17));
                        else if (interact_id.equipped_id.wound_block)
                            ds_list_add(context_desc, 0, ds_list_find_value(global.other_hover, 51));
                        else if (!interact_id.can_remove)
                            ds_list_add(context_desc, 0, "");
                        else if (!scr_backpack_is_empty(other.id, o_inventory.id))
                            ds_list_add(context_desc, 0, "");
                        else
                            ds_list_add(context_desc, 1, 0);
                    }
                    
                    break;
                
                case "Repair":
                    if (instance_exists(o_trade_inventory))
                    {
                        break;
                    }
                    else
                    {
                        var _id = interact_id;
                        var rep_check = false;
                        var _dur = math_round(ds_map_find_value(_id.data, "Duration"));
                        var _max_dur = ds_map_find_value(_id.data, "MaxDuration");
                        var _min_duration = 1;
                        
                        with (o_inv_repkit)
                        {
                            if (owner.object_index != o_trade_inventory)
                                rep_check = true;
                        }
                        
                        if (_id.is_weapon && _dur != _max_dur && _dur >= (_max_dur * _min_duration) && _id.type != "Ring" && _id.type != "Amulet" && ds_map_find_value_ext(_id.data, "identified", false))
                        {
                            ds_list_add(context_name, "Repair", ds_list_find_value(global.context_menu, 16));
                            
                            if (!interact_id.identified || ds_map_find_value(interact_id.data, "is_cursed"))
                                ds_list_add(context_desc, 0, ds_list_find_value(global.other_hover, 71));
                            else if (rep_check)
                                ds_list_add(context_desc, 1, 0);
                            else
                                ds_list_add(context_desc, 0, ds_list_find_value(global.other_hover, 11));
                        }
                        
                        break;
                    }
                
                case "Disarm":
                    var _disarm = 0;
                    ds_list_add(context_name, "Disarm", ds_list_find_value(global.context_menu, 18));
                    
                    with (interact_id)
                    {
                        target = 5376;
                        var _n = 1;
                        
                        if (faction_key == "Player")
                            _n = 2;
                        
                        if (_disarm == 0)
                            _disarm = string(min(100, disarm_chance + (2 * target.AGL * _n) + target.Trap_Disarm_Chance));
                    }
                    
                    ds_list_add(context_desc, 1, ds_list_find_value(global.context_menu, 25) + " " + _disarm + "%");
                    break;
                
                case "Use_Tinker_Trap":
                    if (scr_instance_exists_item(5234, "count", false, UnknownEnum.Value_8) && other.object_index != o_webtrap)
                    {
                        var _disarm = "100";
                        ds_list_add(context_name, "Use_Tinker_Trap", ds_list_find_value(global.context_menu, 111));
                        
                        if (instance_exists(o_db_crowbar))
                            ds_list_add(context_desc, 0, 0);
                        else
                            ds_list_add(context_desc, 1, ds_list_find_value(global.context_menu, 25) + " " + _disarm + "%");
                    }
                    
                    break;
                
                case "Avoid":
                    ds_list_add(context_name, "Avoid", ds_list_find_value(global.context_menu, 19));
                    var _avoid = 0;
                    
                    with (interact_id)
                    {
                        with (o_player)
                            _avoid = string(min(Avoiding_Trap * other.can_avoid, 100));
                    }
                    
                    ds_list_add(context_desc, 1, ds_list_find_value(global.context_menu, 24) + " " + _avoid + "%");
                    break;
                
                case "Use_key":
                    if (other.is_lock && other.isQuest)
                    {
                        var _door_key_array = scr_choose_door_key();
                        var _can_open = _door_key_array[0];
                        var _name = _door_key_array[1];
                        
                        with (other.id)
                            open_consume = _door_key_array[2];
                        
                        if (_can_open)
                        {
                            var _txt = ds_list_find_value(global.context_menu, 20);
                            ds_list_add(context_name, "Use_key", string_replace(_txt, "*item_key*", _name));
                            ds_list_add(context_desc, 1, 0);
                        }
                    }
                    
                    break;
                
                case "Talk":
                    if (room == r_p_tutorial)
                    {
                        break;
                    }
                    else
                    {
                        ds_list_add(context_name, "Talk", ds_list_find_value(global.context_menu, 29));
                        ds_list_add(context_desc, 1, 0);
                        break;
                    }
                
                case "DevInjuryAdd":
                    break;
                
                case "DevInjurySub":
                    break;
                
                case "DevBleed":
                    break;
                
                case "Dialog":
                    var _can_talk = true;
                    
                    if (interact_id.is_player_enemy || !interact_id.can_talk)
                        _can_talk = false;
                    
                    with (interact_id)
                    {
                        if (instance_is(id, 4563) && scr_instance_exists_in_list(5928))
                            _can_talk = false;
                    }
                    
                    if (_can_talk)
                    {
                        ds_list_add(context_name, "Dialog", ds_list_find_value(global.context_menu, 35));
                        ds_list_add(context_desc, 1, 0);
                    }
                    
                    break;
                
                case "Rest":
                    if (o_Meditative_Attitude.is_activate)
                        ds_list_add(context_name, "Rest", ds_list_find_value(global.context_menu, 66));
                    else
                        ds_list_add(context_name, "Rest", ds_list_find_value(global.context_menu, 30));
                    
                    ds_list_add(context_desc, 1, 0);
                    break;
                
                case "Steals":
                    ds_list_add(context_name, "Steals", ds_list_find_value(global.context_menu, 31));
                    ds_list_add(context_desc, 1, 0);
                    break;
                
                case "Atack_Mode":
                    ds_list_add(context_name, "Atack_Mode", ds_list_find_value(global.context_menu, 32));
                    ds_list_add(context_desc, 1, 0);
                    break;
                
                case "Buy":
                    ds_list_add(context_name, "Buy", ds_list_find_value(global.context_menu, 40));
                    
                    if (interact_id.object_index == o_inv_moneybag_trade)
                    {
                        ds_list_add(context_desc, 0, 0);
                        break;
                    }
                    else
                    {
                        var _add = false;
                        
                        with (interact_id)
                        {
                            var _inventories_right_array = scr_inventory_get_right_all();
                            var _inventories_right_array_length = array_length(_inventories_right_array);
                            var _i = 0;
                            
                            while (_i < _inventories_right_array_length)
                            {
                                var _inventory_target = _inventories_right_array[_i];
                                
                                if (scr_inventory_get_cell_free(_inventory_target) != -4)
                                {
                                    _add = true;
                                    break;
                                }
                                else
                                {
                                    _i++;
                                }
                            }
                        }
                        
                        if (!_add)
                            ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 48));
                        else if (o_player.all_money < interact_id.price)
                            ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 36));
                        else if (!__is_undefined(ds_map_find_value(interact_id.data, "delivery_time")))
                            ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 110));
                        else
                            ds_list_add(context_desc, 1, 0);
                        
                        break;
                    }
                
                case "Sell":
                    if (instance_exists(o_trade_inventory))
                    {
                        var _can_sell = true;
                        var _trade_message = "";
                        
                        with (interact_id)
                        {
                            if (!scr_is_buying(o_trade_inventory.owner))
                            {
                                _can_sell = false;
                                _trade_message = trade_message;
                            }
                        }
                        
                        ds_list_add(context_name, "Sell", ds_list_find_value(global.context_menu, 41));
                        
                        if (!_can_sell)
                            ds_list_add(context_desc, 0, _trade_message);
                        else if (o_trade_inventory.owner.gold < interact_id.price)
                            ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 38));
                        else if (!__is_undefined(ds_map_find_value(interact_id.data, "delivery_time")))
                            ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 110));
                        else
                            ds_list_add(context_desc, 1, 0);
                    }
                    
                    break;
                
                case "Sell_child":
                    if (instance_exists(o_trade_inventory))
                    {
                        var _can_sell = true;
                        var _wound_block = false;
                        var _trade_message = "";
                        
                        with (interact_id)
                        {
                            if (!scr_is_buying(o_trade_inventory.owner))
                            {
                                _can_sell = false;
                                _trade_message = trade_message;
                            }
                            
                            _wound_block = (equipped_id == -4) ? false : equipped_id.wound_block;
                        }
                        
                        ds_list_add(context_name, "Sell_child", ds_list_find_value(global.context_menu, 41));
                        
                        if (ds_map_find_value(interact_id.data, "is_cursed"))
                            ds_list_add(context_desc, 0, ds_list_find_value(global.other_hover, 49));
                        else if (_wound_block)
                            ds_list_add(context_desc, 0, ds_list_find_value(global.other_hover, 50));
                        else if (!_can_sell)
                            ds_list_add(context_desc, 0, _trade_message);
                        else if (o_trade_inventory.owner.gold < interact_id.price)
                            ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 38));
                        else if (!__is_undefined(ds_map_find_value(interact_id.data, "delivery_time")))
                            ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 110));
                        else
                            ds_list_add(context_desc, 1, 0);
                    }
                    
                    break;
                
                case "Use_scroll":
                    if (!interact_id.identified)
                    {
                        ds_list_add(context_name, "Use_scroll", ds_list_find_value(global.context_menu, 22));
                        var indentification = scr_instance_exists_item(5222, "count", false, UnknownEnum.Value_8);
                        
                        if (indentification && !instance_exists(o_stash_inventory_right))
                            ds_list_add(context_desc, 1, 0);
                        else
                            ds_list_add(context_desc, 0, ds_list_find_value(global.other_hover, 16));
                    }
                    
                    break;
                
                case "Change_Torch":
                    if (interact_id.sprite_index == s_torch_handler)
                    {
                        ds_list_add(context_name, "Change_Torch", ds_list_find_value(global.context_menu, 124));
                        ds_list_add(context_desc, 1, 0);
                    }
                    else
                    {
                        ds_list_add(context_name, "Change_Torch", ds_list_find_value(global.context_menu, 125));
                        ds_list_add(context_desc, 1, 0);
                    }
                    
                    break;
                
                case "Fire_Torch":
                    if (interact_id.sprite_index == s_torch)
                    {
                        ds_list_add(context_name, "Fire_Torch", ds_list_find_value(global.context_menu, 71));
                        ds_list_add(context_desc, 1, 0);
                    }
                    else if (interact_id.sprite_index == s_torch_lit)
                    {
                        ds_list_add(context_name, "Fire_Torch", ds_list_find_value(global.context_menu, 72));
                        ds_list_add(context_desc, 1, 0);
                    }
                    
                    break;
                
                case "Change_Flag":
                    ds_list_add(context_name, "Change_Flag", ds_list_find_value(global.context_menu, 103));
                    
                    if (instance_exists(o_inv_appearance_flag))
                        ds_list_add(context_desc, 1, 0);
                    else
                        ds_list_add(context_desc, 0, ds_list_find_value(global.context_menu, 104));
                    
                    break;
                
                case "Test_Caravan_Events":
                    var _keys = ds_map_keys_to_array(global.caravan_events_database);
                    _size = array_length(_keys);
                    var _any = false;
                    array_sort(_keys, true);
                    
                    for (var j = 0; j < _size; j++)
                    {
                        var _key = _keys[j];
                        var _data = ds_map_find_value(global.caravan_events_database, _key);
                        
                        if (__is_undefined(_data))
                            continue;
                        
                        if (scr_caravanFollowerExists(ds_map_find_value(_data, "follower")))
                        {
                            ds_list_add(context_name, "Test_Caravan_Events", _key);
                            ds_list_add(context_desc, 1, 0);
                            _any = true;
                        }
                    }
                    
                    if (!_any)
                    {
                        ds_list_add(context_name, "Test_Caravan_Events", "< no caravan followers found >");
                        ds_list_add(context_desc, 1, 0);
                    }
                    
                    break;
                
                case "Test_Animation":
                    var _length = array_length(interact_id.test_animation_array);
                    
                    for (var j = 0; j < _length; j++)
                    {
                        ds_list_add(context_name, "Test_Animation", sprite_get_name(interact_id.test_animation_array[j]));
                        ds_list_add(context_desc, 1, 0);
                    }
                    
                    ds_list_add(context_name, "Test_Eggs_Summon", "Test_Eggs_Summon");
                    ds_list_add(context_desc, 1, 0);
                    break;
                
                case "Test_Eggs_Summon":
                    ds_list_add(context_name, "Test_Eggs_Summon", "Test_Eggs_Summon");
                    ds_list_add(context_desc, 1, 0);
                    break;
                
                case "Test_CaveTier":
                    var _mouseGridX = other.highlightGridX;
                    var _mouseGridY = other.highlightGridY;
                    ds_list_add(context_name, "Test_CaveTier", "Tier 1");
                    array_push(contract_number, 1);
                    ds_list_add(context_desc, 1, 0);
                    ds_list_add(context_name, "Test_CaveTier", "Tier 2");
                    array_push(contract_number, 2);
                    ds_list_add(context_desc, 1, 0);
                    ds_list_add(context_name, "Test_CaveTier", "Tier 3");
                    array_push(contract_number, 3);
                    ds_list_add(context_desc, 1, 0);
                    ds_list_add(context_name, "Test_CaveTier", "Tier 4");
                    array_push(contract_number, 4);
                    ds_list_add(context_desc, 1, 0);
                    ds_list_add(context_name, "Test_CaveTier", "Tier 5");
                    array_push(contract_number, 5);
                    ds_list_add(context_desc, 1, 0);
                    hoverGridX = _mouseGridX;
                    hoverGridY = _mouseGridY;
                    break;
                
                case "Test_CaveClass":
                    var _mouseGridX = global.TestModificationHighlight[0];
                    var _mouseGridY = global.TestModificationHighlight[1];
                    var _dungeonTier = global.debugCaveParam[2];
                    ds_list_add(context_name, "Test_CaveClass", "MineBandits");
                    array_push(contract_number, "MineBandits");
                    ds_list_add(context_desc, 1, 0);
                    ds_list_add(context_name, "Test_CaveClass", "CaveBandits");
                    array_push(contract_number, "CaveBandits");
                    ds_list_add(context_desc, 1, 0);
                    
                    if (_dungeonTier > 1)
                    {
                        ds_list_add(context_name, "Test_CaveClass", "Cavern");
                        array_push(contract_number, "Cavern");
                        ds_list_add(context_desc, 1, 0);
                        ds_list_add(context_name, "Test_CaveClass", "Owergrown");
                        array_push(contract_number, "Owergrown");
                        ds_list_add(context_desc, 1, 0);
                        ds_list_add(context_name, "Test_CaveClass", "Spiders");
                        array_push(contract_number, "Spiders");
                        ds_list_add(context_desc, 1, 0);
                        ds_list_add(context_name, "Test_CaveClass", "MineAbandoned");
                        array_push(contract_number, "MineAbandoned");
                        ds_list_add(context_desc, 1, 0);
                    }
                    
                    hoverGridX = _mouseGridX;
                    hoverGridY = _mouseGridY;
                    break;
                
                case "Test_CaveFractionSet":
                    var _mouseGridX = global.TestModificationHighlight[0];
                    var _mouseGridY = global.TestModificationHighlight[1];
                    var _dungeonClass = global.debugCaveParam[3];
                    var _dungeonTier = global.debugCaveParam[2];
                    var _factionArray;
                    
                    switch (_dungeonClass)
                    {
                        case "Cavern":
                            _factionArray = ["o_wolf", "o_bear", "o_small_troll", "o_gulon"];
                            
                            if (_dungeonTier > 3)
                                array_delete(_factionArray, 0, 1);
                            
                            break;
                        
                        case "Owergrown":
                            _factionArray = ["o_Rockeater_parent"];
                            break;
                        
                        case "Spiders":
                            _factionArray = ["o_Insectoid"];
                            break;
                        
                        case "MineAbandoned":
                            _factionArray = ["o_Rockeater_parent"];
                            break;
                        
                        case "MineBandits":
                            _factionArray = ["o_Bandit"];
                            break;
                        
                        case "CaveBandits":
                        default:
                            _factionArray = ["o_Bandit"];
                            break;
                    }
                    
                    var _factionArraySize = array_length(_factionArray);
                    
                    if (_factionArraySize > 0)
                    {
                        for (var j = 0; j < _factionArraySize; j++)
                        {
                            ds_list_add(context_name, "Test_CaveFractionSet", _factionArray[j]);
                            array_push(contract_number, _factionArray[j]);
                            ds_list_add(context_desc, 1, 0);
                            hoverGridX = _mouseGridX;
                            hoverGridY = _mouseGridY;
                        }
                    }
                    
                    break;
                
                case "Test_Contract":
                    var _mouseGridX = other.highlightGridX;
                    var _mouseGridY = other.highlightGridY;
                    var _dungeon_faction = scr_globaltile_dungeon_get("dungeon_faction", _mouseGridX, _mouseGridY);
                    var _dungeon_village = scr_globaltile_dungeon_get("village_type", _mouseGridX, _mouseGridY);
                    ds_list_add(context_name, "Test_Contract", "Noone");
                    array_push(contract_number, -1);
                    ds_list_add(context_desc, 1, 0);
                    var list = global.contractsDatabaseList;
                    var list_size = ds_list_size(global.contractsDatabaseList);
                    
                    for (var j = 0; j < list_size; j++)
                    {
                        var _contract = ds_list_find_value(list, j);
                        var _contract_village = scr_contract_get_info(_contract, "Village_Type", true);
                        var _contract_faction = scr_contract_get_info(_contract, "Faction", true);
                        var _check_village = _contract_village == "all" || _contract_village == _dungeon_village;
                        
                        if (!_check_village)
                        {
                            if (string_count(",", _contract_village))
                            {
                                var _map_village_array = string_split_custom(_contract_village, ",");
                                _size = array_length(_map_village_array);
                                var k = 0;
                                
                                while (k < _size)
                                {
                                    if (_map_village_array[k] == _dungeon_village)
                                    {
                                        _check_village = true;
                                        break;
                                    }
                                    else
                                    {
                                        k++;
                                    }
                                }
                            }
                        }
                        
                        if (_check_village && _dungeon_faction == _contract_faction)
                        {
                            var _contract_name = ds_map_find_value(_contract, "contract_id");
                            ds_list_add(context_name, "Test_Contract", _contract_name);
                            array_push(contract_number, j);
                            ds_list_add(context_desc, 1, 0);
                            hoverGridX = _mouseGridX;
                            hoverGridY = _mouseGridY;
                        }
                    }
                    
                    break;
                
                case "Test_Modification":
                    var _mouseGridX = global.TestModificationHighlight[0];
                    var _mouseGridY = global.TestModificationHighlight[1];
                    var _dungeon_faction = scr_globaltile_dungeon_get("dungeon_faction", _mouseGridX, _mouseGridY);
                    var _modArray = array_create(0);
                    
                    switch (_dungeon_faction)
                    {
                        case "o_Undead":
                            _modArray = ["N/A", "miasma", "spirits", "whispers", "ritual", "trapgate"];
                            break;
                        
                        case "o_vamp":
                            _modArray = ["N/A", "cannibals", "fever", "ascension", "summoning", "trapgate"];
                            break;
                        
                        case "o_Bandit":
                            _modArray = ["N/A", "trapgate", "discipline", "carouse", "supplies"];
                            break;
                    }
                    
                    var _modSize = array_length(_modArray);
                    
                    if (_modSize > 0)
                    {
                        for (var j = 0; j < _modSize; j++)
                        {
                            ds_list_add(context_name, "Test_Modification", _modArray[j]);
                            array_push(contract_number, _modArray[j]);
                            ds_list_add(context_desc, 1, 0);
                            hoverGridX = _mouseGridX;
                            hoverGridY = _mouseGridY;
                        }
                    }
                    
                    break;
                
                default:
            }
        }
        
        var _size = ds_list_size(context_name);
        var _bp_show_upgrade = asset_get_index("scr_bounty_pouch_should_show_upgrade");
        var _bp_can_upgrade_fn = asset_get_index("scr_bounty_pouch_can_upgrade");
        var _bp_requirement_fn = asset_get_index("scr_bounty_pouch_get_upgrade_requirement_text");
        
        if (_bp_show_upgrade != -1 && script_execute(_bp_show_upgrade, interact_id))
        {
            var _bp_can_upgrade = _bp_can_upgrade_fn != -1 && script_execute(_bp_can_upgrade_fn, interact_id);
            
            if (global.language == 3)
                ds_list_add(context_name, "BountyPouch_Upgrade", "升级");
            else
                ds_list_add(context_name, "BountyPouch_Upgrade", "Upgrade");
            
            if (_bp_can_upgrade)
                ds_list_add(context_desc, 1, 0);
            else if (_bp_requirement_fn != -1)
                ds_list_add(context_desc, 0, script_execute(_bp_requirement_fn, interact_id));
            else
                ds_list_add(context_desc, 0, 0);
            
            _size = ds_list_size(context_name);
        }
        
        var _shop_open_fn = asset_get_index("scr_bounty_shop_open");
        
        if (_shop_open_fn != -1 && variable_instance_exists(interact_id, "data") && ds_map_find_value_ext(interact_id.data, "idName", "") == "bounty_shop_contract")
        {
            if (global.language == 3)
                ds_list_add(context_name, "BountyShop_Open", "打开商店");
            else
                ds_list_add(context_name, "BountyShop_Open", "Open Shop");
            
            ds_list_add(context_desc, 1, 0);
            _size = ds_list_size(context_name);
        }
        
        var _commission_menu = asset_get_index("scr_bounty_revamp_commission_add_menu");
        
        if (_commission_menu != -1 && instance_exists(interact_id))
        {
            script_execute(_commission_menu, interact_id, context_name, context_desc);
            _size = ds_list_size(context_name);
        }
        
        var _cache_open_fn = asset_get_index("scr_bounty_cache_open");
        
        if (_cache_open_fn != -1 && variable_instance_exists(interact_id, "data") && ds_map_find_value_ext(interact_id.data, "idName", "") == "bounty_cache")
        {
            if (global.language == 3)
                ds_list_add(context_name, "BountyCache_Open", "打开宝箱");
            else
                ds_list_add(context_name, "BountyCache_Open", "Open Cache");
            
            ds_list_add(context_desc, 1, 0);
            _size = ds_list_size(context_name);
        }
        
        if (_size == 0)
        {
            instance_destroy();
            exit;
        }
        
        for (var i = 0; i < _size; i++)
            width = max(width, string_width(ds_list_find_value(context_name, i)) / 2);
        
        audio_play_sound(snd_gui_context_menu, 3, 0);
    }
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_2,
    Value_8 = 8
}
