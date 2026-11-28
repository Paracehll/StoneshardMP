if (!instance_exists(o_controller) || !instance_exists(owner))
{
    instance_destroy();
    exit;
}

var _target = target;
var _material = Material;
var _category = Category;
var _is_use = false;
var _tile_object = scr_tile_mark_get_instance(x div 26, y div 26);
var _k = 1;
var _n = 0.5;
var _is_player = is_player(owner);
var _owner = owner;

if (_is_player)
{
    if (Weight == "Light")
        _k = 0.75;
    else if (Weight == "Heavy")
        _k = 2;
    else if (Weight == "Very Light")
        _k = 0.5;
    
    if (_material == "glass" || _material == "pottery")
        _n = 5;
    else if (_material == "metal")
        _n = 2.5;
    else if (_material == "gem" || _material == "wood")
        _n = 1;
}

var _alcoEvent = function()
{
    var _eff = -4;
    _eff = scr_effect_create(5952, max(30, loot_object.charge * 30), target, target);
};

var _wetEvent = function()
{
    var _eff = -4;
    _eff = scr_effect_create(5933, max(20, loot_object.charge * 20), target, target);
    scr_put_out_the_fire_on_tile();
};

var _bottleEvent = function()
{
    if (instance_is(target, 3805) && target.faction_key == "Brigand")
        scr_random_speech("bottleThrowBandit", -4, target);
};

var _rottenEvent = function()
{
    var _eff = -4;
    
    if (scr_chance_value(7))
    {
        if (instance_is(target, 3805) && target.typeID != "Undead" && target.typeID != "Vampire")
            _eff = scr_effect_create(5930, 3, target, target);
    }
    
    if (instance_is(target, 3805) && target.faction_key == "Brigand")
        scr_morale_reduce(3, target);
};

var _bleedEvent = function()
{
    if (!instance_is(target, 3805))
        return 0;
    
    var _eff = -4;
    var _bleedingChance = 0;
    
    if (Weight == "Very Light")
        _bleedingChance = 10;
    else if (Weight == "Light")
        _bleedingChance = 20;
    else if (Weight == "Medium")
        _bleedingChance = 35;
    else if (Weight == "Heavy" || Weight == "Very Heavy")
        _bleedingChance = 50;
    
    if (target.last_skill_damage > 0)
    {
        if (scr_chance_value(clamp(_bleedingChance - target.Bleeding_Resistance, 0, 100)))
            _eff = scr_bleedChange(target, "tors", irandom_range(6, 12), target.Bleeding_Resistance);
    }
};

if (_is_player)
    scr_noise_produce(scr_noise_throw(id), x div 26, y div 26);

if (Category == "alcohol")
{
    _alcoEvent();
    _bottleEvent();
}

if (loot_object.object_index == o_loot_inhaler || loot_object.object_index == o_loot_paregoric)
    _alcoEvent();

if (IsLiquid)
{
    _wetEvent();
    _bottleEvent();
    scr_bgRenderCreateDecal(2065);
}
else if (loot_object.object_index == o_loot_bottle)
{
    _bottleEvent();
}

if (string_ends_with(object_get_name(loot_object.object_index), "_rot") && loot_object.object_index != o_loot_fig_rot)
    _rottenEvent();

var _lootName;

with (loot_object)
{
    _lootName = scr_actionsLogGetNameItem(id);
    visible = true;
    culling = 1;
    var _ground = scr_is_ground(x, y);
    
    if (!_ground)
    {
        dropToShallow();
    }
    else
    {
        var _instance = scr_tile_get_instance(x, y);
        
        if (_instance && object_is_ancestor(_instance.object_index, o_door_parent) && instance_exists(o_player))
        {
            var _array = scr_side_point_target(o_player.x div 26, o_player.y div 26, x div 26, y div 26);
            x += _array[0];
            y += _array[1];
            event_user(2);
        }
    }
    
    if (_ground)
    {
        switch (object_index)
        {
            case o_loot_bottle:
                if (instance_exists(_target))
                {
                    if (object_is_ancestor(_target.object_index, o_enemy))
                    {
                        target = _target;
                        log_text = scr_actionsLogGetAction("drink");
                        atrdlist = ds_map_find_value(data, "atrdlist");
                        _is_use = true;
                        scr_potion_use(true);
                    }
                }
                
                break;
            
            case o_loot_libessence:
                if (instance_exists(_target))
                {
                    with (_target)
                    {
                        if (object_is_ancestor(object_index, o_enemy))
                        {
                            if (object_index == o_manticore)
                            {
                                if (HP <= (max_hp * 0.2))
                                {
                                    destroy_instances();
                                    HP = 0;
                                    manticoreDeathType = 7941;
                                }
                            }
                            
                            scr_effect_create(3050, 1, id, id);
                            _is_use = true;
                        }
                    }
                }
                
                break;
            
            case o_loot_smokebomb:
                if (_is_player)
                    scr_npc_trigger_player_assault(10, false);
                
                scr_guiAnimation(choose(2031, 2032), 1, 1, false);
                scr_audio_play_at(1158);
                scr_create_smoke(5686);
                
                with (scr_loot(4479, x, y, 100))
                    event_user(2);
                
                instance_destroy();
                break;
            
            case o_loot_hedgehog:
            case o_loot_hedgehog_rot:
                scr_damage_init();
                Piercing_Damage = 2;
                scr_damage_with_calc(_target, true);
                break;
            
            case o_loot_stained_glass:
                scr_damage_init();
                Piercing_Damage = 4;
                scr_damage_with_calc(_target, true);
                break;
            
            case o_loot_puffball:
            case o_loot_puffball_rot:
                if (_is_player)
                    scr_npc_trigger_player_assault();
                
                scr_damage_init();
                Poison_Damage = 6;
                var _stun_chance = 120;
                var _poison_smoke_duration = irandom_range(5, 7);
                
                if (object_index == o_loot_puffball_rot)
                {
                    Poison_Damage = 10;
                    _stun_chance = 150;
                    _poison_smoke_duration = irandom_range(3, 4);
                }
                
                scr_damage_with_calc(_target, true);
                
                with (_target)
                {
                    if (object_is_ancestor(object_index, o_unit) && scr_chance_value(_stun_chance - Stun_Resistance))
                    {
                        if (scr_chance_value(50))
                            scr_effect_create(5917, 2, id, id);
                        else
                            scr_effect_create(5930, 4, id, id);
                    }
                }
                
                scr_guiAnimation(choose(2031, 2032), 1, 1, false);
                scr_audio_play_at(1158);
                
                with (instance_create_depth(x, y, 0, o_skill_aura_poison_smoke_puffball))
                {
                    owner = _owner;
                    duration = _poison_smoke_duration;
                }
                
                instance_destroy();
                break;
            
            case o_loot_bomb_bee:
                if (!scr_pat_prototype(x, y, 0, 0))
                {
                    with (instance_create_depth(x, y, 0, o_enemy_spawner))
                    {
                        alarm[0] = 15;
                        unit = 5145;
                    }
                }
                else
                {
                    var _array = scr_free_tile_array(x, y, 1);
                    
                    if (is_array(_array))
                    {
                        with (instance_create_depth(x + _array[0], y + _array[1], 0, o_enemy_spawner))
                        {
                            alarm[0] = 15;
                            unit = 5145;
                        }
                    }
                }
                
                if (_is_player)
                    scr_npc_trigger_player_assault();
                
                _material = "glass";
                break;
            
            case o_loot_bomb_fire:
                if (scr_is_ground(x, y))
                    scr_audio_play_at(choose(971, 972, 973));
                else
                    scr_audio_play_at(choose(124, 708, 230));
                
                if (instance_exists(_target))
                {
                    if (object_is_ancestor(_target.object_index, o_enemy) && scr_chance_value(100 - _target.Fire_Resistance))
                    {
                        scr_effect_create(5912, 6, _target, _owner);
                        
                        if (is_method(variable_struct_get(self, "postTakeDamage")))
                            scr_unit_try_invoke_post_damage(_target, _owner);
                    }
                }
                
                var _last = instance_find(o_explosion_impact, 0);
                instance_create_depth(x, y, 0, o_explosion_hole);
                scr_create_smth_around(5485, 1, x, y, false, 60);
                
                with (instance_create_depth(x, y, 0, o_explosion_impact))
                    alarm[4] = 1;
                
                with (o_explosion_impact)
                {
                    if (id > _last)
                    {
                        owner = _owner;
                        name = _lootName;
                    }
                }
                
                if (_is_player)
                    scr_npc_trigger_player_assault();
                
                instance_destroy();
                break;
            
            case o_loot_bomb_acid:
                repeat (random_range(3, 9))
                {
                    with (instance_create_depth(x + random_range(-5, 5), y, 0, o_acid_particles))
                    {
                        direction = irandom_range(120, 60);
                        speed = random_range(3, 10);
                    }
                }
                
                if (instance_exists(_target))
                {
                    if (object_is_ancestor(_target.object_index, o_enemy) && scr_chance_value(100 - _target.Caustic_Resistance))
                        scr_effect_create(5913, 5, _target, _target);
                }
                
                with (instance_create_depth(x, y, -20, o_acidpool))
                    owner = _owner;
                
                if (_is_player)
                    scr_npc_trigger_player_assault();
                
                instance_destroy();
                break;
            
            case o_loot_caltrop:
                if (_is_player && !instance_exists(o_BlackTablet_ritual_controller))
                    scr_npc_trigger_player_assault(10, true, id, 1);
                
                break;
            
            case o_loot_postal_pigeon:
            case o_loot_postal_pigeon_rot:
                scr_guiAnimation(10958, 1, 1, 0);
                instance_destroy();
                scr_simple_particles_create(13686, 8);
                
                with (scr_loot_drop(x, y, 8273))
                {
                    event_user(2);
                    event_user(1);
                }
                
                break;
            
            case o_loot_net:
                if (instance_exists(_target))
                {
                    if (object_is_ancestor(_target.object_index, o_enemy) && !_target.isFakeMob)
                    {
                        var _size = _target.size;
                        
                        if (_target.material_type != "ectoplasm")
                        {
                            if (_size == "small" || _size == "medium" || _size == "large")
                            {
                                scr_create_debuff_net(_target, _target, ds_map_find_value(data, "Duration"));
                                
                                if (_is_player)
                                {
                                    scr_npc_trigger_player_assault();
                                    
                                    if (scr_atr("classKey") == "Beastslayer")
                                        scr_random_speech("trapNetHilda");
                                }
                                
                                instance_destroy();
                            }
                        }
                    }
                }
                
                break;
            
            case o_loot_oil:
                scr_effect_create(5953, 30, _target, _target);
                scr_bgRenderCreateDecal(2065);
                break;
            
            case o_loot_ale:
            case o_loot_mug_water:
            case o_loot_silver_cup_water:
            case o_loot_golden_cup_water:
            case o_loot_wooden_bowl_water:
            case o_loot_pot_water:
            case o_loot_hunting_horn_water:
            case o_loot_cleansing_goblet_water:
            case o_loot_wooden_bucket_water:
            case o_loot_chalice_water:
            case o_loot_pot_milk:
            case o_loot_pot_milk_rot:
                with (scr_loot_drop(x, y, dishes_object))
                    event_user(2);
                
                instance_destroy();
                break;
            
            case o_loot_tomato:
            case o_loot_tomato_rot:
                scr_guiAnimation(2005, 1, 1, 0);
                scr_bgRenderCreateDecal(2061);
                scr_audio_play_at(975);
                instance_destroy();
                break;
            
            case o_loot_barberry:
            case o_loot_barberry_rot:
                scr_guiAnimation(2005, 1, 1, 0);
                scr_audio_play_at(975);
                instance_destroy();
                break;
            
            case o_loot_blueberry:
            case o_loot_blueberry_rot:
                scr_guiAnimation(2007, 1, 1, 0);
                scr_audio_play_at(975);
                instance_destroy();
                break;
            
            case o_loot_gooseberry:
            case o_loot_gooseberry_rot:
                scr_guiAnimation(2008, 1, 1, 0);
                scr_audio_play_at(975);
                instance_destroy();
                break;
            
            case o_loot_lingonberry:
            case o_loot_lingonberry_rot:
                scr_guiAnimation(2005, 1, 1, 0);
                scr_audio_play_at(975);
                instance_destroy();
                break;
            
            case o_loot_raspberry:
            case o_loot_raspberry_rot:
                scr_guiAnimation(2009, 1, 1, 0);
                scr_audio_play_at(975);
                instance_destroy();
                break;
            
            case o_loot_whortleberry:
            case o_loot_whortleberry_rot:
                scr_guiAnimation(2007, 1, 1, 0);
                scr_audio_play_at(975);
                instance_destroy();
                break;
            
            case o_loot_egg:
                scr_guiAnimation(1523, 1, 1, 0);
                scr_simple_particles_create(15482, 5);
                scr_bgRenderCreateDecal(7882);
                scr_audio_play_at(975);
                instance_destroy();
                break;
            
            case o_loot_egg_rot:
                scr_guiAnimation(13304, 1, 1, 0);
                scr_simple_particles_create(15482, 5);
                scr_bgRenderCreateDecal(7882);
                scr_audio_play_at(975);
                instance_destroy();
                break;
            
            case o_loot_harpy_egg_raw:
            case o_loot_harpy_egg_rot:
                scr_guiAnimation(13304, 1, 1, 0);
                scr_simple_particles_create(15482, 5);
                scr_bgRenderCreateDecal(7882);
                scr_audio_play_at(975);
                instance_destroy();
                break;
            
            case o_loot_wildegg:
            case o_loot_wildegg_rot:
                scr_guiAnimation(13304, 1, 1, 0);
                scr_simple_particles_create(8595, 5);
                scr_bgRenderCreateDecal(7882);
                scr_audio_play_at(975);
                instance_destroy();
                break;
        }
    }
    
    if (_is_player)
    {
        if (other.is_weapon)
        {
            scr_duration_decrese_simple(0.5, id);
        }
        else if (ds_exists(data, ds_type_map))
        {
            if (other.duration_change > 0)
            {
                var _dur = ds_map_find_value_ext(data, "Duration", 0);
                var _max_dur = ds_map_find_value_ext(data, "MaxDuration", 0);
                
                if (_max_dur != 0)
                {
                    var _change = _dur - 0.5;
                    var _min_dur = (object_index == o_loot_torch) ? 0 : 1;
                    ds_map_replace(data, "Duration", max(_min_dur, _change));
                }
            }
        }
    }
}

with (loot_object)
{
    scr_lootTileSpecialEventProcessor();
    _tile_object = scr_tile_get_instance(x, y);
    
    if (_tile_object)
    {
        if (object_is_ancestor(_tile_object.object_index, o_barrier))
            scr_loot_drop(x, y, id, false);
    }
    
    _tile_object = scr_tile_mark_get_instance(x div 26, y div 26);
}

if (instance_exists(loot_object))
{
    if (_tile_object && instance_exists(_tile_object))
    {
        if (object_is_ancestor(_tile_object.object_index, o_trap))
        {
            if ((Weight == "Heavy" || Weight == "Very Heavy") || (is_weapon && type != "dagger" && type != "bow" && type != "sling" && ds_map_find_value(loot_object.data, "Armor_Type") != "Light"))
            {
                with (_tile_object)
                {
                    if (!is_disarm)
                    {
                        target = -4;
                        diss = 200;
                        image_speed = 1;
                        locate = 1;
                        is_disarm = true;
                        scr_audio_play_at(sound_dmg);
                        scr_actionsLog("trapThrow", [scr_actionsLogGetName(id)]);
                        event_user(3);
                        event_user(11);
                    }
                }
            }
        }
    }
}

if (instance_exists(loot_object))
{
    if (is_shield_block)
    {
        instance_destroy(loot_object);
    }
    else
    {
        with (loot_object)
        {
            var _snd = drop_gui_sound;
            
            if (scr_is_ground(x, y) != 1)
            {
                if (other.Weight == "Heavy" || other.Weight == "Medium")
                    _snd = choose(513, 2320, 2313);
                else
                    _snd = choose(124, 708, 230);
            }
            
            scr_audio_play_at(_snd, 520);
        }
    }
}

if (_material == "glass" || _material == "pottery")
{
    if (_material == "glass")
        _bleedEvent();
    
    if (scr_is_ground(x, y))
        scr_audio_play_at(choose(971, 972, 973));
    else
        scr_audio_play_at(choose(124, 708, 230));
    
    event_user(eventGlassPotteryEvents);
    
    if (!_is_use)
        scr_actionsLog("throwShatter", [_lootName]);
    
    total_destroy = true;
    instance_destroy(loot_object);
}

with (loot_object)
{
    if (object_is(object_index, 4127) && ds_map_find_value(data, "is_fire") == true)
    {
        var _is_ground = scr_is_ground(x, y);
        
        if (_is_ground != 1 || object_index != o_loot_torch)
        {
            scr_torch_off(_is_ground != 1);
            
            if (object_is(object_index, 1195))
                scr_lamp_attach_to_belt(false);
        }
        
        scr_torch_loot_light_active_update(true);
    }
}

with (loot_object)
{
    if (object_is_ancestor(object_index, o_loot_dish_with_plate))
    {
        if (plate != 4497)
        {
            scr_bgRenderCreateDecal(2065);
            
            with (scr_loot_drop(x, y, plate))
                event_user(2);
            
            instance_destroy();
        }
    }
}

if (DestroyOnHit)
{
    with (loot_object)
        instance_destroy();
}

if (isSlingThrow)
    scr_duration_decrese_simple(1, scr_get_weapon_id_equipped());

scr_enemy_missile_agro();
instance_destroy();
