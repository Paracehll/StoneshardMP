function saveSelfData()
{
    var _map = __dsDebuggerMapCreate();
    ds_map_set(_map, "xscale", image_xscale);
    ds_map_set(_map, "HP", HP);
    ds_map_set(_map, "MP", MP);
    ds_map_set(_map, "Pain", Pain);
    ds_map_set(_map, "Backfire_Damage", Backfire_Damage);
    ds_map_set(_map, "grid_x", grid_x);
    ds_map_set(_map, "grid_y", grid_y);
    ds_map_set(_map, "draw_x", draw_x);
    ds_map_set(_map, "draw_y", draw_y);
    ds_map_set(_map, "alarmPercent", alarmPercent);
    ds_map_set(_map, "state", state);
    ds_map_set(_map, "id_name", id_name);
    ds_map_set(_map, "sprite", sprite_get_name(default_sprite));
    ds_map_set(_map, "ArmorDurability", ArmorDurability);
    ds_map_set(_map, "image_index", image_index);
    ds_map_set(_map, "gain_xp", gain_xp);
    ds_map_set(_map, "can_drop_loot", can_drop_loot);
    ds_map_set(_map, "Block_RecoveryStatus", Block_RecoveryStatus);
    ds_map_set(_map, "isFakeMob", isFakeMob);
    ds_map_set(_map, "morale", morale_value);
    ds_map_set(_map, "morale_max", morale_max);
    ds_map_set(_map, "start_x", x_start);
    ds_map_set(_map, "start_y", y_start);
    ds_map_set(_map, "is_threated_at_player", is_threated_at_player);
    ds_map_set(_map, "Fire_Damage_Progress", Fire_Damage_Progress);
    ds_map_set(_map, "Shock_Damage_Progress", Shock_Damage_Progress);
    ds_map_set(_map, "Poison_Damage_Progress", Poison_Damage_Progress);
    ds_map_set(_map, "Frost_Damage_Progress", Frost_Damage_Progress);
    ds_map_set(_map, "Caustic_Damage_Progress", Caustic_Damage_Progress);
    ds_map_set(_map, "Arcane_Damage_Progress", Arcane_Damage_Progress);
    ds_map_set(_map, "Unholy_Damage_Progress", Unholy_Damage_Progress);
    ds_map_set(_map, "Sacred_Damage_Progress", Sacred_Damage_Progress);
    ds_map_set(_map, "Psionic_Damage_Progress", Psionic_Damage_Progress);
    ds_map_set(_map, "contract_loot", contract_loot);
    ds_map_set(_map, "ammoCount", ammoCount);
    ds_map_set(_map, "has_torch", has_torch);
    
    if (is_o_NPC_ancestor)
        ds_map_set(_map, "is_player_suspect", is_player_suspect);
    
    if (is_shoot)
    {
        ds_map_set(_map, "reload", reload);
        
        if (isCrossbowmanEnemy)
            ds_map_set(_map, "crossbowIsLoaded", crossbowIsLoaded);
    }
    
    ds_map_set(_map, "isSummoning", isSummoning);
    ds_map_set(_map, "callerId", callerId);
    var _transitionPosition = -1;
    var _size = ds_list_size(global.agred_enemy_list);
    
    for (var i = 0; i < _size; i++)
    {
        var _arr = ds_list_find_value(global.agred_enemy_list, i);
        
        if (_arr[0] == id)
        {
            _transitionPosition = _arr[1];
            break;
        }
    }
    
    if (_transitionPosition >= 0)
        ds_map_set(_map, "in_transition", _transitionPosition);
    
    var _buffs = saveSelfBuffs();
    ds_map_add_list(_map, "buffList", _buffs);
    _size = array_length(skill_id_name);
    
    for (var i = 0; i < _size; i++)
    {
        var _skill_id = skill_id_name[i];
        ds_map_replace(data, _skill_id, scr_get_value_Dmap(_skill_id, "KD"));
    }
    
    _size = ds_list_size(pass_skill);
    
    for (var i = 0; i < _size; i++)
    {
        var _skill = ds_list_find_value(pass_skill, i);
        
        if (instance_exists(_skill))
        {
            var _skill_id = object_get_name(_skill.object_index);
            ds_map_replace(data, _skill_id, _skill.save_counter);
        }
    }
    
    ds_map_add(_map, "dataMap", json_encode(data));
    ds_map_add(_map, "Body_Parts_map", json_encode(Body_Parts_map));
    return _map;
}

function loadSelfData(arg0)
{
    static _load = function(arg0)
    {
        var _result = ds_map_find_value(map, arg0);
        
        if (!__is_undefined(_result))
            return _result;
        else
            return variable_instance_get(id, arg0);
    };
    
    map = ds_map_clone(arg0);
    image_xscale = _load("xscale");
    Pain = _load("Pain");
    Backfire_Damage = _load("Backfire_Damage");
    grid_x = _load("grid_x");
    grid_y = _load("grid_y");
    draw_x = _load("draw_x");
    draw_y = _load("draw_y");
    id_name = _load("id_name");
    Block_RecoveryStatus = _load("Block_RecoveryStatus");
    isFakeMob = _load("isFakeMob");
    Fire_Damage_Progress = _load("Fire_Damage_Progress");
    Shock_Damage_Progress = _load("Shock_Damage_Progress");
    Poison_Damage_Progress = _load("Poison_Damage_Progress");
    Frost_Damage_Progress = _load("Frost_Damage_Progress");
    Caustic_Damage_Progress = _load("Caustic_Damage_Progress");
    Arcane_Damage_Progress = _load("Arcane_Damage_Progress");
    Unholy_Damage_Progress = _load("Unholy_Damage_Progress");
    Sacred_Damage_Progress = _load("Sacred_Damage_Progress");
    Psionic_Damage_Progress = _load("Psionic_Damage_Progress");
    isSummoning = _load("isSummoning");
    callerId = _load("callerId");
    morale_value = _load("morale");
    morale_max = _load("morale_max");
    x_start = _load("start_x");
    y_start = _load("start_y");
    is_threated_at_player = _load("is_threated_at_player");
    contract_loot = _load("contract_loot");
    has_torch = _load("has_torch");
    
    if (is_shoot)
    {
        ammoCount = _load("ammoCount");
        reload = _load("reload");
        
        if (isCrossbowmanEnemy)
            crossbowIsLoaded = _load("crossbowIsLoaded");
    }
    
    var _gain_xp = _load("gain_xp");
    
    if (!__is_undefined(_gain_xp))
        gain_xp = _gain_xp;
    
    var _can_drop = _load("can_drop_loot");
    
    if (!__is_undefined(_can_drop))
        can_drop_loot = _can_drop;
    
    var _spr = _load("sprite");
    
    if (!is_o_NPC_ancestor)
    {
        sprite_index = sprite_get_index(_spr, sprite_index);
        spr = sprite_index;
    }
    else
    {
        is_player_suspect = _load("is_player_suspect");
    }
    
    var _transitionPosition = ds_map_find_value(map, "in_transition");
    
    if (object_is_ancestor(object_index, c_zombie))
    {
        image_index = _load("image_index");
        
        if (image_index != 0 && variable_instance_exists(id, "enemyTag"))
        {
            var _name = name;
            scr_param(string(enemyTag) + " NH", false);
            name = _name;
        }
    }
    
    if (!__is_undefined(_transitionPosition))
        ds_list_add(global.agred_enemy_list, [id, _transitionPosition]);
    
    var _ArmorDurability = ds_map_find_value(map, "ArmorDurability");
    
    if (!__is_undefined(_ArmorDurability))
        ArmorDurability = _ArmorDurability;
    
    var _body_map = ds_map_find_value(map, "Body_Parts_map");
    
    if (!__is_undefined(_body_map))
    {
        Body_Parts_map = __dsDebuggerMapDestroy(Body_Parts_map);
        Body_Parts_map = __dsDebuggerJsonDecode(_body_map);
    }
    
    var buff_list = ds_map_find_value(map, "buffList");
    
    if (!object_is(object_index, 3987))
    {
        xx = (grid_x * 26) + 13;
        yy = (grid_y * 26) + 13;
    }
    else
    {
        xx = x;
        yy = y;
    }
    
    if (!__is_undefined(buff_list))
        buffs_loading_list = ds_list_clone(buff_list);
    
    state = _load("state");
    alarmPercent = _load("alarmPercent");
    scr_atr_calc(id);
    HP = _load("HP");
    MP = _load("MP");
    
    if (state == "flee")
    {
        state = "";
        scr_stateFlee();
        skip_turn = true;
    }
    else if (state == "work")
    {
        if (array_length(target_array) > 0)
        {
            time_period = scr_npc_get_global_info("current_time");
            
            if (time_period > 3)
            {
                time_period = 0;
                scr_npc_set_global_info("current_time", time_period);
            }
            
            var _prev_target = target_array[time_period];
            
            if (instance_exists(o_time_controller))
                time_period = o_time_controller.time_period;
            
            var _target = target_array[time_period];
            
            if (_prev_target == _target)
            {
                if (instance_exists(_target))
                {
                    if (_target == instance_nearest(x, y, o_NPC_target))
                        previous_target = _target;
                }
            }
        }
    }
    else if (state != "jailed")
    {
        var _is_crime_validate = true;
        
        if (!is_o_NPC_ancestor)
            skip_turn = true;
        
        if (state == "attack")
        {
            if (is_o_NPC_ancestor)
            {
                if (scr_globaltile_get("has_crime") || scr_isSafeLocation())
                    _is_crime_validate = scr_npc_crime_validate();
            }
            
            if (_is_crime_validate)
            {
                skip_turn = true;
                is_player_enemy = true;
                is_neutral = false;
                suspicious_text = ds_list_find_value(global.other_hover, 37);
                
                if (is_o_NPC_ancestor)
                    array_push(combat_array, "Player");
            }
            else
            {
                state = "idle";
            }
        }
        else if (state == "npc combat")
        {
            is_neutral = false;
        }
    }
    
    data = __dsDebuggerMapDestroy(data);
    data = __dsDebuggerJsonDecode(ds_map_find_value(map, "dataMap"));
    var _size = ds_map_size(data);
    var _skill_id = ds_map_find_first(data);
    
    for (var i = 0; i < _size; i++)
    {
        var _cooldown = ds_map_find_value(data, _skill_id);
        scr_create_skill_map(_skill_id);
        
        if (_cooldown)
        {
            _cooldown++;
            scr_set_kd(_skill_id, "KD", _cooldown);
        }
        
        _skill_id = ds_map_find_next(data, _skill_id);
    }
    
    _size = ds_list_size(pass_skill);
    
    for (var i = 0; i < _size; i++)
    {
        var _skill = ds_list_find_value(pass_skill, i);
        
        if (instance_exists(_skill))
        {
            _skill_id = object_get_name(_skill.object_index);
            var _counter = ds_map_find_value(data, _skill_id);
            
            if (!__is_undefined(_counter))
            {
                with (_skill)
                    save_counter = scr_real_lite(_counter);
            }
        }
    }
    
    map = __dsDebuggerMapDestroy(map);
    
    if (is_shoot)
    {
        if (string_count("melee", _spr))
            scr_enemyArcherChangeToMeleeParam();
    }
}
