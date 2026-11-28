var _target = target;

with (scr_enemy_create(x, y, unit_object, false))
{
    HP = other.restore_percent * max_hp;
    MP = other.restore_percent * max_mp;
    gain_xp *= other.gain_xp_k;
    scr_agred(100);
    scr_enemy_registration();
    skip_turn = true;
    spr = other.unit_sprite;
    sprite_index = spr;
    scr_units_sprites_init();
    can_drop_loot = false;
    ArmorDurability = 0;
    
    if (instance_exists(_target))
    {
        unitParamName = _target.unitParamName;
        
        if (string_count("Melee", unitParamName))
            scr_param(unitParamName, false);
        
        is_quest_corpse = _target.is_quest_corpse;
        ammoCount = _target.ammoCount;
        is_shoot = _target.is_shoot;
        
        if (object_is_ancestor(object_index, c_zombie))
            image_index = _target.enemy_image_index;
        
        if (is_shoot)
        {
            if (!_target.is_shoot)
                scr_enemyArcherChangeToMeleeParam();
        }
    }
    
    if (is_quest_corpse)
        ds_map_replace(data, "is_quest_item", true);
    
    scr_def_calc(false);
    var _size = array_length(skill_id_name);
    
    for (var i = 0; i < _size; i++)
    {
        var _skill = skill_id_name[i];
        var _kd = max(0, round((scr_get_value_Dmap(_skill, "max_KD") * Cooldown_Reduction) / 100)) * other.KD_percent;
        scr_set_kd(_skill, "KD", _kd);
    }
    
    if (other.buff != -4)
        scr_effect_create(other.buff, other.buff_duration, id, id);
}

with (target)
    instance_destroy();

instance_destroy();
