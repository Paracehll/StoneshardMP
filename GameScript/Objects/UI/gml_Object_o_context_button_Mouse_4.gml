if (is_activate && instance_exists(interact_id))
{
    switch (func)
    {
        case "Swap":
            var _x = o_player.x;
            var _y = o_player.y;
            
            with (o_player)
                scr_change_coordinat(other.interact_id.x, other.interact_id.y);
            
            with (interact_id)
            {
                scr_change_coordinat(_x, _y);
                ds_grid_set(o_controller.posgrid, grid_x, grid_y, id);
                scr_collision_add_enemy(o_controller.newgrid, grid_x, grid_y);
            }
            
            if (global.floor_counter > 0)
                scr_allturn();
            
            break;
        
        case "Take_Trap":
            with (interact_id)
                scr_takeTrap();
            
            break;
        
        case "Dismissal":
            with (interact_id)
                scr_caravanFollowerRemove(object_get_name(object_index));
            
            break;
        
        case "Change_Torch":
            with (interact_id)
            {
                if (scr_tile_distance_min(5376, id) <= 1 && o_player.y > y)
                {
                    event_user(0);
                }
                else
                {
                    interract_event = 0;
                    scr_delay_move_grid();
                }
            }
            
            break;
        
        case "Fire_Torch":
            with (interact_id)
            {
                if (sprite_index == s_torch)
                    scr_torch_stuff_next_state_prepare(id, 12289, "lightOn", true);
                else
                    scr_torch_stuff_next_state_prepare(id, 15051, "lightOff", true);
                
                if (scr_tile_distance_min(5376, id) <= 1 && o_player.y > y)
                {
                    event_user(11);
                }
                else
                {
                    interract_event = 11;
                    scr_delay_move_grid();
                }
            }
            
            break;
        
        case "Change_Flag":
            with (interact_id)
            {
                if (scr_tile_distance(5376, id) <= 1)
                {
                    event_user(0);
                }
                else
                {
                    interract_event = 0;
                    scr_delay_move_grid();
                }
            }
            
            break;
        
        case "Drain":
            with (interact_id)
            {
                if (is_pot)
                    scr_inventory_change_item(dishes_object);
                else
                    scr_item_destroy();
            }
            
            with (o_craftingMenu)
                event_user(3);
            
            break;
        
        case "Move_Dummy":
        case "Change_Dummy":
            with (interact_id)
            {
                action = other.func;
                
                if (scr_tile_distance(5376, id) <= 1)
                {
                    event_user(8);
                }
                else
                {
                    interract_event = 8;
                    scr_delay_move_grid();
                }
            }
            
            break;
        
        case "Take_Apart":
            var _id = interact_id;
            
            with (_id)
                _id = (object_index != o_inv_slot) ? children : id;
            
            with (_id)
            {
                scr_item_set_stollen();
                var _material = ds_map_find_value(_id.data, "Material");
                
                if (_material != "metal")
                    audio_play_sound(snd_skill_armor_adjustment_cloth_leather, 2, 0);
                else
                    audio_play_sound(snd_skill_armor_adjustment_metal, 2, 0);
                
                scr_item_destroy();
                
                repeat (fragment_cloth01)
                    scr_inventory_add_item(4871, o_inventory.id);
                
                repeat (fragment_cloth02)
                    scr_inventory_add_item(1437, o_inventory.id);
                
                repeat (fragment_cloth03)
                    scr_inventory_add_item(3861, o_inventory.id);
                
                repeat (fragment_cloth04)
                    scr_inventory_add_item(5838, o_inventory.id);
                
                repeat (fragment_leather01)
                    scr_inventory_add_item(5717, o_inventory.id);
                
                repeat (fragment_leather02)
                    scr_inventory_add_item(1110, o_inventory.id);
                
                repeat (fragment_leather03)
                    scr_inventory_add_item(6334, o_inventory.id);
                
                repeat (fragment_leather04)
                    scr_inventory_add_item(53, o_inventory.id);
                
                repeat (fragment_metal01)
                    scr_inventory_add_item(1887, o_inventory.id);
                
                repeat (fragment_metal02)
                    scr_inventory_add_item(4657, o_inventory.id);
                
                repeat (fragment_metal03)
                    scr_inventory_add_item(2561, o_inventory.id);
                
                repeat (fragment_metal04)
                    scr_inventory_add_item(2604, o_inventory.id);
                
                repeat (fragment_gold)
                    scr_inventory_add_item(3666, o_inventory.id);
            }
            
            break;
        
        case "Enter_Well":
            with (interact_id)
            {
                if (scr_tile_distance(5376, id) <= 1)
                {
                    event_user(0);
                }
                else
                {
                    interract_event = 0;
                    scr_delay_move_grid();
                }
            }
            
            break;
        
        case "Take Bed":
            with (interact_id)
            {
                if (scr_tile_distance(5376, id) <= 1)
                {
                    event_user(9);
                }
                else
                {
                    interract_event = 9;
                    scr_delay_move_grid();
                }
            }
            
            break;
        
        case "Flay":
            with (interact_id)
            {
                scr_item_destroy();
                audio_play_sound(snd_skill_flaying_birds, 4, 0);
                var _resorcefullness = instance_exists(o_pass_skill_resourcefulness) && o_pass_skill_resourcefulness.is_open;
                var _is_hunting_secret = scr_playerPerkExists(62) && scr_chance_value(20);
                var _is_hunters_grit = false;
                
                if (scr_atr("Hunter's Grit", 0))
                    _is_hunters_grit = scr_chance_value(scr_atr("Hunter's Grit", 0));
                
                var _length = array_length(loot_array);
                
                for (var i = 0; i < _length; i++)
                {
                    var _loot = loot_array[i];
                    
                    if (_loot == 5101 || _loot == 5095)
                    {
                        if (!_resorcefullness && !_is_hunters_grit && !_is_hunting_secret)
                        {
                        }
                        else
                        {
                            if (_loot == 5101)
                                achivmentListCheck("Master_Tracker", "o_loot_hide_squirrel");
                            else
                                achivmentListCheck("Master_Tracker", "o_loot_hide_snake");
                            
                            scr_inventory_add_item(_loot, o_inventory.id);
                        }
                    }
                    else
                    {
                        scr_inventory_add_item(_loot, o_inventory.id);
                    }
                }
            }
            
            break;
        
        case "Play":
            if (!instance_exists(o_music_menu))
                scr_guiCreateContainer(global.guiBaseContainerVisible, 9560);
            
            break;
        
        case "Set_Trap":
            with (interact_id)
            {
                action = "Set_Trap";
                
                if (scr_tile_distance(5376, id) <= 1)
                {
                    event_user(10);
                }
                else
                {
                    interract_event = 10;
                    scr_delay_move_grid();
                }
            }
            
            break;
        
        case "Open_Bag":
            with (interact_id)
            {
                if (scr_tile_distance(5376, id) <= 1)
                {
                    event_user(14);
                }
                else
                {
                    interract_event = 14;
                    scr_delay_move();
                }
            }
            
            break;
        
        case "Load_Ammo":
            scr_crossbow_insert_bolt();
            break;
        
        case "Surrender":
            with (interact_id)
                scr_player_surrender(id);
            
            break;
        
        case "Unload_Ammo":
            scr_crossbow_reject_bolt();
            break;
        
        case "Switch_Ammo":
            with (interact_id)
                event_user(10);
            
            break;
        
        case "Take All":
            with (interact_id)
            {
                if (scr_tile_distance(5376, id) <= 1)
                {
                    loot_target = -4;
                    
                    if (instance_is(id, 4100))
                        event_user(3);
                }
                else
                {
                    scr_delay_move();
                }
            }
            
            break;
        
        case "Ritual":
            with (interact_id)
            {
                if (scr_can_interract_posgrid(id, in_grid))
                {
                    event_user(2);
                }
                else
                {
                    interract_event = 2;
                    scr_delay_move_grid();
                }
            }
            
            break;
        
        case "Drink":
            with (interact_id)
            {
                if (scr_can_interract_posgrid(id, in_grid))
                {
                    event_user(0);
                }
                else
                {
                    interract_event = 0;
                    scr_delay_move_grid();
                }
            }
            
            break;
        
        case "Split_Stack":
            with (interact_id)
            {
                with (scr_guiCreateContainer(global.guiBaseContainerVisible, 5795))
                {
                    owner = other.id;
                    event_user(15);
                }
            }
            
            break;
        
        case "Fill_Flask":
            with (interact_id)
            {
                if (scr_can_interract_posgrid(id, in_grid))
                {
                    event_user(2);
                }
                else
                {
                    interract_event = 2;
                    scr_delay_move_grid();
                }
            }
            
            break;
        
        case "Take_Loot":
            with (parent.loot_array[max(0, position - 1)])
            {
                if (scr_tile_distance(5376, id) <= 1)
                {
                    loot_target = id;
                    event_user(3);
                }
                else
                {
                    loot_target = id;
                    
                    if (scr_pat_prototype(x, y, 0, 0))
                        scr_delay_move_grid();
                    else
                        scr_delay_move();
                }
            }
            
            break;
        
        case "Test_Skill":
            break;
        
        case "Test_Eggs_Summon":
            with (interact_id)
            {
                duration = 0;
                event_user(2);
            }
            
            break;
        
        case "Open":
            with (interact_id)
            {
                if (scr_can_interract_posgrid(id, in_grid))
                {
                    if (!is_lock)
                        event_user(0);
                    else
                        event_user(4);
                }
                else
                {
                    interract_event = 0 + (4 * is_lock);
                    
                    if (!in_grid)
                        scr_delay_move();
                    else
                        scr_delay_move_grid();
                }
            }
            
            break;
        
        case "Toggle_Visor":
            with (o_gui_no_click)
                instance_destroy();
            
            with (o_visor_toggle)
            {
                event_perform(ev_alarm, 5);
                
                if (image_index == 0)
                    event_user(2);
            }
            
            break;
        
        case "Fire":
            with (interact_id)
            {
                if (scr_can_interract_posgrid(id, in_grid))
                {
                    event_user(2);
                }
                else
                {
                    interract_event = 2;
                    
                    if (!in_grid)
                        scr_delay_move();
                    else
                        scr_delay_move_grid();
                }
            }
            
            break;
        
        case "Dig":
            with (interact_id)
            {
                if (scr_can_interract_posgrid(id, in_grid))
                {
                    event_user(0);
                }
                else
                {
                    interract_event = 0;
                    
                    if (!in_grid)
                        scr_delay_move();
                    else
                        scr_delay_move_grid();
                }
            }
            
            break;
        
        case "Cook":
            with (interact_id)
            {
                if (scr_can_interract_posgrid(id, in_grid))
                {
                    event_user(0);
                }
                else
                {
                    interract_event = 0;
                    
                    if (!in_grid)
                        scr_delay_move();
                    else
                        scr_delay_move_grid();
                }
            }
            
            break;
        
        case "Sleep":
            with (interact_id)
            {
                if (scr_can_interract_posgrid(id, in_grid))
                {
                    event_user(0);
                }
                else
                {
                    interract_event = 0;
                    
                    if (!in_grid)
                        scr_delay_move();
                    else
                        scr_delay_move_grid();
                }
            }
            
            break;
        
        case "Buy":
            scr_trade_item(4748, 4749, interact_id);
            break;
        
        case "Dialog":
            with (interact_id)
            {
                if (scr_tile_distance_min(id, 5376) <= 1)
                {
                    event_user(13);
                }
                else
                {
                    interract_event = 13;
                    
                    with (instance_create_depth(x, y, 0, o_delayed_move_grid))
                        target = other.id;
                    
                    with (o_player)
                        context_target_id = other.id;
                }
            }
            
            break;
        
        case "Sell":
        case "Sell_child":
            if (is_activate)
                scr_trade_item(4749, 4748, interact_id);
            
            break;
        
        case "Eat":
            with (interact_id)
                event_user(13);
            
            break;
        
        case "Talk":
            with (o_gui_no_click)
                instance_destroy();
            
            with (o_shout)
            {
                event_perform(ev_alarm, 5);
                
                if (image_index == 0)
                    event_user(2);
            }
            
            break;
        
        case "Rest":
            with (o_gui_no_click)
                instance_destroy();
            
            with (o_Meditative_Attitude)
            {
                event_perform(ev_alarm, 5);
                is_draw = true;
                check_can_press = false;
                scr_guiInteractiveEventPerform(id, 4);
                
                if (!o_attitudes_menu.active)
                    is_draw = false;
                
                check_can_press = true;
            }
            
            break;
        
        case "Steals":
            with (o_Stealthy_Attitude)
            {
                is_draw = true;
                scr_guiInteractiveEventPerform(id, 4);
                
                if (!o_attitudes_menu.active)
                    is_draw = false;
            }
            
            break;
        
        case "Atack_Mode":
            with (o_gui_no_click)
                instance_destroy();
            
            with (o_Aggressive_Attitude)
            {
                is_draw = true;
                check_can_press = false;
                event_perform(ev_alarm, 5);
                scr_guiInteractiveEventPerform(id, 4);
                
                if (!o_attitudes_menu.active)
                    is_draw = false;
                
                check_can_press = true;
            }
            
            break;
        
        case "Replace":
            with (interact_id)
            {
                var _is_replace = false;
                var _has_owner = scr_inv_atr("HasOwner");
                var _left_container = scr_inventory_get_left_current();
                var _right_container = scr_inventory_get_right_current();
                var _target_place = (owner == _left_container) ? _right_container : _left_container;
                var _target_place_only = instance_number(o_container_parent) == 2;
                
                if (can_stack)
                    _is_replace = scr_inventory_stack(_target_place, id, true, false, true, _target_place_only);
                
                if (!_is_replace)
                {
                    var _target_containers = (_target_place == _left_container) ? scr_inventory_get_left_all() : scr_inventory_get_right_all();
                    var _length = array_length(_target_containers);
                    var i = 0;
                    
                    while (i < _length)
                    {
                        _target_place = _target_containers[i];
                        
                        if (scr_can_replace_item(id, _target_place, true) && scr_inventory_get_cell_free(_target_place, id) != -4)
                        {
                            _is_replace = scr_inventory_add(_target_place);
                            break;
                        }
                        else
                        {
                            i++;
                        }
                    }
                }
                
                if (_is_replace)
                {
                    equipped = false;
                    equipped_id = -4;
                    equipped_highlight_alpha = 0;
                    
                    if (!audio_is_playing(drop_gui_sound))
                        audio_play_sound(drop_gui_sound, 4, 0);
                    
                    scr_item_placed();
                    scr_steal();
                    scr_allturn();
                }
            }
            
            break;
        
        case "Attack":
            with (o_player)
                lock_movement = false;
            
            instance_destroy(o_gui_no_click);
            global.attack_mode_on = true;
            scr_cursorInteract(interact_id);
            global.attack_mode_on = false;
            break;
        
        case "Explore":
            with (interact_id)
            {
                if (HP >= 1 || state == "KO")
                    scr_exploreMenuOpen(id);
            }
            
            break;
        
        case "Throw":
        case "Throw_Sling":
        case "Throw_Fire_Torch":
            with (scr_guiCreateInteractive(global.guiBaseContainerVisible, 6420, depth, -100, -100))
            {
                var _id = id;
                parent = other.interact_id;
                
                if (other.func == "Throw_Fire_Torch")
                    torch_set_lit = true;
                
                if (other.func == "Throw_Sling")
                {
                    isSlingThrow = true;
                    
                    with (o_weapon_slot_parent)
                    {
                        with (children)
                        {
                            if (equipped && type == "sling")
                            {
                                _id.slingCRT = scr_inv_atr("CRT");
                                _id.slingRange = scr_inv_atr("Rng");
                                _id.slingDamage = scr_inv_atr("DMG");
                                _id.slingHit_Chance = scr_inv_atr("Hit_Chance");
                                _id.slingCRT = scr_inv_atr("CRT");
                            }
                        }
                    }
                }
            }
            
            break;
        
        case "Stack":
            with (instance_create_depth(interact_id.x, interact_id.y, 0, o_skill_stack))
            {
                parent = other.interact_id;
                event_user(10);
            }
            
            break;
        
        case "Hack":
        case "Hack_Lockpick":
            var _consum_id = -4;
            
            with (interact_id)
            {
                if (other.func == "Hack")
                {
                    _consum_id = scr_instance_exists_item(5234, "data", false, UnknownEnum.Value_8, "duration");
                    
                    if (_consum_id)
                    {
                        open_consume = _consum_id;
                        open_skill = 6419;
                    }
                }
                else
                {
                    _consum_id = scr_instance_exists_item(5236, "data", false, UnknownEnum.Value_8, "charge");
                    
                    if (_consum_id)
                    {
                        open_consume = _consum_id;
                        open_skill = 6395;
                    }
                }
            }
            
            if (!_consum_id)
            {
                break;
            }
            else
            {
                if (scr_tile_distance_min(5376, interact_id) <= 1)
                {
                    with (interact_id)
                        event_user(7);
                }
                else
                {
                    with (interact_id)
                    {
                        interract_event = 7;
                        scr_delay_move_grid();
                    }
                }
                
                break;
            }
        
        case "Hack_Tinker":
            with (interact_id)
            {
                _consum_id = scr_instance_exists_item(5234, "data", false, UnknownEnum.Value_8, "duration");
                
                if (_consum_id)
                {
                    open_consume = _consum_id;
                    open_skill = 6419;
                }
            }
            
            if (scr_tile_distance_min(5376, interact_id) <= 1)
            {
                with (interact_id)
                    event_user(7);
            }
            else
            {
                with (interact_id)
                {
                    interract_event = 7;
                    scr_delay_move_grid();
                }
            }
            
            break;
        
        case "Use_Tinker_Trap":
            with (o_player)
                context_target_id = -4;
            
            if (instance_exists(interact_id) && interact_id.is_disarm)
            {
                break;
            }
            else
            {
                with (interact_id)
                {
                    interract_event = 6;
                    var _consum_id = scr_instance_exists_item(5234, "data", false, UnknownEnum.Value_8, "duration");
                    
                    if (_consum_id)
                    {
                        open_skill = 6419;
                        open_consume = _consum_id;
                    }
                    
                    if (scr_tile_distance_min(5376, id) <= 1)
                    {
                        event_user(6);
                    }
                    else
                    {
                        interract_event = 6;
                        scr_delay_move_grid();
                    }
                }
                
                break;
            }
        
        case "Exit":
            with (interact_id)
            {
                if (scr_can_interract_posgrid(id, in_grid))
                    event_user(0);
                else
                    scr_delay_move_grid();
            }
            
            break;
        
        case "Break":
            if (instance_exists(interact_id))
            {
                if (object_is_ancestor(interact_id.object_index, o_trap))
                    interact_id = instance_nearest(interact_id.x, interact_id.y, o_runic_boulder);
                
                with (interact_id)
                {
                    if (scr_can_interract_posgrid(id, in_grid))
                    {
                        with (o_gui_no_click)
                            instance_destroy();
                        
                        event_user(1);
                    }
                    else
                    {
                        interract_event = 1;
                        
                        if (in_grid)
                            scr_delay_move_grid();
                        else
                            scr_delay_move();
                    }
                }
            }
            
            break;
        
        case "Pick Up":
            with (interact_id)
            {
                if (scr_tile_distance(5376, id) < 2)
                    event_user(0);
                else
                    scr_delay_move_grid();
            }
            
            break;
        
        case "Use":
            with (interact_id)
            {
                if (instance_exists(o_state_irrationality) && scr_chance_value(5 + (5 - (scr_atr("Morale") / 10)) + (5 - (scr_atr("Sanity") / 10))))
                {
                    scr_skill_call_buff(6161, 5376, id);
                }
                else
                {
                    call_from_context = true;
                    event_user(14);
                    call_from_context = false;
                }
            }
            
            break;
        
        case "Attach_to_Belt":
            with (interact_id)
                event_user(13);
            
            break;
        
        case "Use_Fragment":
            with (interact_id)
            {
                if (instance_exists(o_state_irrationality) && scr_chance_value(5 + (5 - (scr_atr("Morale") / 10)) + (5 - (scr_atr("Sanity") / 10))))
                {
                    scr_skill_call_buff(6161, 5376, id);
                }
                else
                {
                    var _skill = skill;
                    skill = 6406;
                    event_user(14);
                    skill = _skill;
                }
            }
            
            break;
        
        case "Douse":
            with (interact_id)
                event_perform_object(o_inv_consum_active, ev_other, ev_user14);
            
            break;
        
        case "Use_cons":
            with (interact_id)
            {
                if (instance_exists(o_state_irrationality) && scr_chance_value(5 + (5 - (scr_atr("Morale") / 10)) + (5 - (scr_atr("Sanity") / 10))))
                    scr_skill_call_buff(6161, 5376, id);
                else
                    event_user(14);
            }
            
            break;
        
        case "Drop":
            with (interact_id)
                event_user(15);
            
            break;
        
        case "BountyPouch_Upgrade":
            var _bp_upgrade_fn = asset_get_index("scr_bounty_pouch_upgrade");
            
            if (_bp_upgrade_fn != -1)
                script_execute(_bp_upgrade_fn, interact_id);
            
            break;
        
        case "BountyShop_Open":
            var _shop_open = asset_get_index("scr_bounty_shop_open");
            
            if (_shop_open != -1)
                script_execute(_shop_open, interact_id);
            
            break;
        
        case "BountyRevamp_CommissionDialogue":
            var _commission_dialogue = asset_get_index("scr_bounty_revamp_commission_dialogue_open");
            
            if (_commission_dialogue != -1)
                script_execute(_commission_dialogue, interact_id);
            
            break;
        
        case "BountyCache_Open":
            var _cache_open = asset_get_index("scr_bounty_cache_open");
            
            if (_cache_open != -1)
                script_execute(_cache_open, interact_id);
            
            break;
        
        case "Repair":
            if (instance_exists(o_inv_repkit))
            {
                with (instance_create_depth(interact_id.x, interact_id.y, 0, o_skill_repair_item))
                {
                    show = false;
                    interact_id = other.interact_id;
                    parent = instance_nearest(x, y, o_inv_repkit);
                    event_user(1);
                }
            }
            
            break;
        
        case "Equip":
            with (interact_id)
                event_user(5);
            
            break;
        
        case "Remove":
            with (interact_id.equipped_id)
                event_user(5);
            
            break;
        
        case "Avoid":
            with (interact_id)
            {
                can_disarm = false;
                
                with (scr_delay_move())
                    is_trap_avoid = true;
                
                with (o_player)
                    context_target_id = -4;
            }
            
            break;
        
        case "Destroy_Boulder":
            if (instance_exists(interact_id))
            {
                interact_id = instance_nearest(interact_id.x, interact_id.y, o_runic_boulder);
                
                with (interact_id)
                {
                    last_attacker = -4;
                    event_user(3);
                }
                
                scr_allturn();
            }
            
            break;
        
        case "Destroy_Entity":
            if (instance_exists(interact_id))
            {
                with (interact_id)
                {
                    HP = 0;
                    
                    if (object_index == o_mana_crystal)
                        corpse_sprite = 4394;
                }
                
                scr_allturn();
            }
            
            break;
        
        case "Destroy_All_Boulder":
            with (o_runic_boulder)
            {
                if (is_player(owner))
                    event_user(3);
            }
            
            scr_allturn();
            break;
        
        case "Destroy":
            if (scr_tile_distance(5376, interact_id) <= 1)
            {
                with (interact_id)
                    event_user(1);
            }
            else
            {
                with (interact_id)
                {
                    interract_event = 1;
                    scr_delay_move_grid();
                }
            }
            
            break;
        
        case "Disarm":
            with (interact_id)
            {
                if (!is_disarm)
                {
                    if (scr_tile_distance_min(5376, id) <= 1)
                    {
                        scr_stop_player();
                        inside_preditor = true;
                        event_user(5);
                        inside_preditor = false;
                    }
                    else
                    {
                        inside_preditor = true;
                        interract_event = 5;
                        scr_delay_move_grid();
                    }
                }
            }
            
            break;
        
        case "Use_key":
            with (interact_id)
                open_skill = 6398;
            
            if (scr_tile_distance(5376, interact_id) <= 1)
            {
                with (interact_id)
                    event_user(7);
            }
            else
            {
                with (interact_id)
                {
                    interract_event = 7;
                    scr_delay_move_grid();
                }
            }
            
            break;
        
        case "Use_scroll":
            var _consum = scr_instance_exists_item(5222, "data", false, UnknownEnum.Value_8, "charge");
            scr_use_consum_skill(_consum, 6400);
            break;
        
        case "Bandage":
            var _item = [5183, 5182, 1437, 3861, 5838];
            var _consum = -4;
            var _length = array_length(_item);
            var i = 0;
            
            while (i < _length)
            {
                _consum = scr_instance_exists_item(_item[i], "data", false, UnknownEnum.Value_8, "charge");
                
                if (_consum)
                    break;
                else
                    i++;
            }
            
            scr_use_consum_skill(_consum, 6406);
            break;
        
        case "Salve":
            var _consum = scr_instance_exists_item(5186, "data", false, UnknownEnum.Value_8, "charge");
            scr_use_consum_skill(_consum, 6413);
            break;
        
        case "Use_Leeches":
            var _consum = scr_instance_exists_item(5184, "data", false, UnknownEnum.Value_8, "charge");
            scr_use_consum_skill(_consum, 6407);
            break;
        
        case "Splint":
            var _consum = scr_instance_exists_item(5178, "data", false, UnknownEnum.Value_8, "charge");
            scr_use_consum_skill(_consum, 6405);
            break;
        
        case "Operation":
            var _consum = scr_instance_exists_item(5179, "data", false, UnknownEnum.Value_8, "duration");
            scr_use_consum_skill(_consum, 6414);
            break;
        
        case "Use_Fleawort":
            var _consum = scr_instance_exists_item(5165, "data", false, UnknownEnum.Value_8, "charge");
            scr_use_consum_skill(_consum, 6408);
            break;
        
        case "DevBleed":
            var _bleed_index = __asset_get_index("o_db_bleed_" + interact_id.keyMap);
            var _bleed = scr_instance_exists_in_list(_bleed_index, o_player.buffs);
            
            if (!_bleed)
                scr_effect_create(__asset_get_index("o_db_bleed_" + interact_id.keyMap), 10);
            
            break;
        
        case "DevInjuryAdd":
            if (interact_id.keyMap != "")
            {
                var _condition = ds_map_find_value(o_player.Body_Parts_map, interact_id.keyMap);
                
                if (_condition < 100)
                {
                    var _change = 10;
                    scr_injuryChange(o_player.id, interact_id.keyMap, _change);
                }
            }
            
            break;
        
        case "DevInjurySub":
            if (interact_id.keyMap != "")
            {
                var condition = ds_map_find_value(o_player.Body_Parts_map, interact_id.keyMap);
                
                if (condition >= 0)
                {
                    var _change = -10;
                    scr_injuryChange(o_player.id, interact_id.keyMap, _change);
                }
            }
            
            break;
        
        case "Trade":
            with (interact_id)
            {
                if (scr_tile_distance_min(5376, id) <= 1)
                {
                    event_user(14);
                }
                else
                {
                    interract_event = 14;
                    
                    with (instance_create_depth(x, y, 0, o_delayed_move_grid))
                        target = other.id;
                    
                    with (o_player)
                        context_target_id = other.id;
                }
            }
            
            break;
        
        case "Test_Caravan_Events":
            if (name != "< no caravan followers found >")
            {
                scr_caravanEventDelete();
                
                if (scr_caravanEventActivate(name))
                {
                    var _payload = ds_map_find_value(global.caravan_event_active, "payload");
                    scr_caravanEventPayloadAdd("disable_validation", true);
                    
                    with (o_player)
                    {
                        scr_atr_set_simple("localX", x);
                        scr_atr_set_simple("localY", y);
                    }
                    
                    scr_smoothRoomChange(room);
                }
            }
            
            break;
        
        case "Test_Animation":
            with (interact_id)
            {
                scr_npc_change_animation(__asset_get_index(other.name));
                
                with (o_player)
                    context_target_id = -4;
            }
            
            break;
        
        case "Test_CaveTier":
            var _mouseGridX = parent.hoverGridX;
            var _mouseGridY = parent.hoverGridY;
            var _interact_id = parent.interact_id;
            var _tier = parent.contract_number[position];
            scr_globaltile_dungeon_set("dungeon_tier", _tier, _mouseGridX, _mouseGridY);
            instance_destroy(guiParent);
            global.debugCaveParam = [_mouseGridX, _mouseGridY, _tier, "MineBandits", "o_bandit"];
            global.TestModificationHighlight = [_mouseGridX, _mouseGridY, _interact_id];
            scr_create_context_menu("Test_CaveClass");
            break;
        
        case "Test_CaveClass":
            var _mouseGridX = parent.hoverGridX;
            var _mouseGridY = parent.hoverGridY;
            var _interact_id = interact_id;
            var _class = parent.contract_number[position];
            global.debugCaveParam[3] = _class;
            instance_destroy(guiParent);
            global.TestModificationHighlight = [_mouseGridX, _mouseGridY, _interact_id];
            scr_create_context_menu("Test_CaveFractionSet");
            break;
        
        case "Test_CaveFractionSet":
            var _mouseGridX = parent.hoverGridX;
            var _mouseGridY = parent.hoverGridY;
            var _faction = parent.contract_number[position];
            global.debugCaveParam[4] = _faction;
            scr_dungeon_reset_special(_mouseGridX, _mouseGridY, true);
            instance_destroy(guiParent);
            break;
        
        case "Test_Contract":
            var _mouseGridX = parent.hoverGridX;
            var _mouseGridY = parent.hoverGridY;
            var _dungeon_has_contract = scr_globaltile_dungeon_get("has_contract", _mouseGridX, _mouseGridY);
            
            if (_dungeon_has_contract)
            {
                var _contract_map = scr_globaltile_dungeon_get("contract_map", _mouseGridX, _mouseGridY);
                _contract_map = scr_contract_get_map(_contract_map);
                
                if (_contract_map)
                {
                    with (o_time_controller)
                    {
                        scr_contract_delete(_contract_map, false);
                        ds_map_replace(_contract_map, "Refresh", 0);
                    }
                }
            }
            
            var _reset_time = scr_globaltile_dungeon_get("dungeon_reset", _mouseGridX, _mouseGridY);
            
            if (_reset_time != -4)
                scr_dungeon_reset_with_contract(_mouseGridX, _mouseGridY, false);
            
            var _contract_number = parent.contract_number[position];
            
            if (_contract_number != -1)
            {
                var _contract_map = ds_list_find_value(global.contractsDatabaseList, _contract_number);
                var _contract;
                
                with (o_time_controller)
                    _contract = scr_contract_add(_contract_map, _mouseGridX, _mouseGridY);
                
                _contract_number = scr_contract_get_index(_contract);
                var _room_type = scr_globaltile_get("village_type", _mouseGridX, _mouseGridY);
                var _location = "Osbrook";
                
                if (_room_type == "r_Mannshire")
                    _location = "Mannshire";
                else if (_room_type == "r_Brynn_NW")
                    _location = "Brynn";
                
                global.contract_test_number = _contract_number;
            }
            else
            {
                var _contractId = scr_globaltile_dungeon_get("contract_map", _mouseGridX, _mouseGridY);
                
                if (_contractId != -4)
                {
                    var _contract_map = scr_contract_get_map(_contractId);
                    scr_contract_delete(_contract_map);
                }
            }
            
            var _interact_id = parent.interact_id;
            instance_destroy(guiParent);
            global.TestModificationHighlight = [_mouseGridX, _mouseGridY, _interact_id];
            scr_create_context_menu("Test_Modification");
            break;
        
        case "Test_Modification":
            var _mouseGridX = parent.hoverGridX;
            var _mouseGridY = parent.hoverGridY;
            var _mod_name = parent.contract_number[position];
            scr_globaltile_dungeon_set("dungeon_modification", _mod_name, _mouseGridX, _mouseGridY);
            break;
    }
    
    with (guiParent)
    {
        if (!guiDestroyed)
        {
            audio_play_sound(snd_gui_accept_choose_click, 2, 0);
            instance_destroy();
        }
    }
}

enum UnknownEnum
{
    Value_8 = 8
}
