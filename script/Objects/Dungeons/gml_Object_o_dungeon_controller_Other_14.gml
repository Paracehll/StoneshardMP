var _save_exists = scr_locationRoomHasSaveData(scr_locationGenerateTag(), scr_locationRoomGenerateTag());
var _modification = settings.Modification;
var _buff = -4;

switch (_modification)
{
    case "miasma":
        with (instance_create_depth(-50, -50, 0, o_smoke))
        {
            force = true;
            maxParticlesMultiplier = 0.4;
            particleTypesArray = [global.miasmaParticle];
            particleTypesArrayLength = 1;
        }
        
        if (scr_globaltile_dungeon_get("boss_alive"))
            _buff = 5937;
        
        break;
    
    case "whispers":
        if (scr_globaltile_dungeon_get("boss_alive"))
            _buff = 1628;
        
        break;
    
    case "ritual":
        if (scr_globaltile_dungeon_get("boss_alive"))
            _buff = 3587;
        
        break;
    
    case "spirits":
        with (o_tomb)
            ghostChance *= 10;
        
        break;
    
    case "summoning":
        if (_save_exists)
        {
            with (o_proselyte_blood_golem)
                event_user(11);
        }
        else
        {
            var _sigils = array_create(0);
            var _size = ds_list_size(floorRoomsList);
            var _count = choose(3, 4);
            var _sigilRoomList = __dsDebuggerListCreate();
            ds_list_copy(_sigilRoomList, floorRoomsList);
            ds_list_shuffle(_sigilRoomList);
            
            for (var i = 0; i < _size; i++)
            {
                var _room = ds_list_find_value(_sigilRoomList, i);
                
                if (scr_chance_value(100))
                {
                    var trapsArray = scr_dungeonTileFindByType(_room, "Trap");
                    var _rnd = irandom(array_length(trapsArray) - 1);
                    
                    if (_rnd > 0)
                    {
                        var _randomTrapPlace = trapsArray[_rnd];
                        var _x = ((_room.X + _randomTrapPlace[0]) * 26) + 13;
                        var _y = ((_room.Y + _randomTrapPlace[1]) * 26) + 13;
                        instance_create_depth(_x, _y, 0, o_sign_of_darkness_summoning);
                        _count--;
                        
                        if (_count <= 0)
                            break;
                    }
                }
            }
            
            _sigilRoomList = __dsDebuggerListDestroy(_sigilRoomList);
        }
        
        break;
    
    case "ascension":
        if (!_save_exists)
        {
            with (o_enemy)
            {
                if (isAscension)
                {
                    if (!scr_instance_exists_in_list(2971))
                    {
                        scr_effect_create(959, -1, id, id);
                        scr_effect_create(2971, -1, id, id);
                        scr_effect_create(9091, -1, id, id);
                    }
                }
                
                if (instance_is(id, 3807) && !scr_globaltile_dungeon_get("ascension_has_ended"))
                {
                    if (!scr_instance_exists_in_list(6121))
                        scr_effect_create(6121, -1, id, id);
                }
            }
        }
        
        break;
    
    case "fever":
        with (instance_create_depth(-50, -50, 0, o_smoke))
        {
            force = true;
            maxParticlesMultiplier = 0.4;
            particleTypesArray = [global.feverParticle];
            particleTypesArrayLength = 1;
        }
        
        if (scr_globaltile_dungeon_get("boss_alive"))
            _buff = 2062;
        
        break;
    
    case "discipline":
        if (!_save_exists)
        {
            with (o_enemy)
            {
                if (object_is(object_index, 3892) && !object_is(object_index, 3944))
                {
                    if (!scr_instance_exists_in_list(1295))
                        scr_effect_create(1295, -1, id, id);
                }
            }
        }
        
        break;
    
    case "supplies":
        if (!_save_exists)
        {
            var _tier = scr_globaltile_dungeon_get("dungeon_tier", global.playerGridX, global.playerGridY, 1);
            
            with (o_enemy)
            {
                if (object_is(object_index, 3892) && !object_is(object_index, 3944) && scr_chance_value(40))
                {
                    var _skill = choose("Throw_Axe", "Throw_Dagger", "Drink_Potion");
                    
                    if (_tier > 3)
                        _skill = choose("Throw_Axe", "Throw_Dagger", "Drink_Potion", "Throw_Fire_Bomb", "Throw_Acid_Bomb", "Throw_Bee_Bomb");
                    
                    scr_create_skill_map(_skill);
                    
                    if (scr_chance_value(40) && Pattern != "Melee")
                        scr_create_skill_map("Throw_Caltrop");
                }
            }
        }
        
        break;
    
    case "carouse":
        if (!_save_exists)
        {
            var _key = "carouse_apply" + string(global.floor_counter);
            
            if (!scr_globaltile_dungeon_get(_key))
            {
                scr_globaltile_dungeon_set(_key, true);
                
                with (o_enemy)
                {
                    if (object_is(object_index, 3892) && !object_is(object_index, 3944) && scr_chance_value(50))
                    {
                        var _effect = choose(602, 5938, 5957, 5959, 5958, 6133, 6132, 6134, 6135, 6136);
                        
                        if (ds_list_size(buffs) == 0)
                            scr_effect_create(_effect, -1, id, id);
                    }
                }
            }
        }
        
        break;
    
    case "cannibals":
        if (!_save_exists)
        {
            with (o_enemy)
            {
                switch (object_index)
                {
                    case o_proselyte_martyr:
                    case o_proselyte_tormentor_chain:
                    case o_proselyte_brander:
                    case o_proselyte_anmarrak_tentacle:
                    case o_proselyte_blood_golem:
                    case o_proselyte_wormbearer:
                    case o_proselyte_worm:
                        break;
                    
                    default:
                        if (object_is_ancestor(object_index, o_vamp))
                            scr_create_skill_map("Cannibalistic_Craze");
                        
                        break;
                }
            }
        }
        
        break;
}

if (_buff != -4)
{
    if (!instance_exists(_buff))
        scr_effect_create(_buff, -1);
}

var _questType = settings.QuestType;

switch (_questType)
{
    case "bastion_HostageOsbrook":
    case "bastion_HostageMannshire":
    case "bastion_HostageDenbrie":
    case "bastion_HostageRottenWillow":
    case "bastion_HostageEmissar":
    case "bastion_StolenGoods":
        if (global.floor_counter == settings.FloorNumber && !_save_exists)
        {
            var _enemy_array = [];
            
            with (o_enemy)
            {
                if (!is_o_NPC_ancestor && !object_is(object_index, 3944))
                {
                    if (roomEntityIsLoaded)
                        break;
                    
                    if (!persistent)
                        array_push(_enemy_array, id);
                }
            }
            
            _enemy_array = array_shuffle(_enemy_array);
            var _enemy_count = array_length(_enemy_array);
            
            if (_enemy_count)
            {
                var _item_count = 3;
                var _contract_loot = "o_loot_key_warehouse";
                
                if (_questType != "bastion_StolenGoods")
                {
                    _item_count = 0;
                    _contract_loot = "o_loot_key_prison_contract";
                    
                    with (o_door_parent)
                    {
                        if (isQuest)
                        {
                            _item_count = 1;
                            break;
                        }
                    }
                }
                
                if (_item_count > 0)
                {
                    if (scr_chance_value(50))
                    {
                        with (o_enemy)
                        {
                            if (isMiniboss)
                            {
                                contract_loot = _contract_loot;
                                _item_count--;
                                break;
                            }
                        }
                    }
                    
                    if (_item_count > 0)
                    {
                        for (var i = 0; i < _enemy_count; i++)
                        {
                            with (_enemy_array[i])
                            {
                                if (!isMiniboss)
                                {
                                    contract_loot = _contract_loot;
                                    _item_count--;
                                }
                            }
                            
                            if (_item_count == 0)
                                break;
                        }
                    }
                }
            }
        }
        
        break;
    
    case "crypt_Manuscripts":
        instance_create_depth(-50, -50, 0, o_dungeon_contract_manuscripts_controller);
        break;
    
    case "catacombs_Relic":
        if (!scr_instance_exists_item(5135))
            scr_effect_create(2706, -1, 5376, 5376, 1);
        
        break;
}
