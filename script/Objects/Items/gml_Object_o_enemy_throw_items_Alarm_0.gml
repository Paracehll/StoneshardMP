if (instance_exists(target) && instance_exists(owner))
{
    if (target.object_index != o_attacked_target)
        target = scr_shoot_target_miss(target, owner, Hit_Chance, false);
    
    var _loot_object;
    
    if (is_string(loot_object))
        _loot_object = scr_weapon_loot(loot_object, target.x, target.y, 100, UnknownEnum.Value_1, "dynamic", "drop", "default", false);
    else
        _loot_object = scr_loot(loot_object, target.x, target.y, 100, false);
    
    with (_loot_object)
    {
        is_throw = true;
        event_user(1);
        event_user(2);
        visible = false;
        culling = 0;
        
        if (object_is(object_index, 4127))
            scr_torch_loot_light_active_update(false);
        
        if (other.Duration != 0)
            scr_inv_atr_set("Duration", other.Duration);
    }
    
    with (instance_create_depth(owner.x, owner.y - 6.5, 0, o_throwed_loot))
    {
        _loot_object.throw_id = id;
        sprite_index = _loot_object.sprite_index;
        image_speed = 0;
        loot_object = _loot_object;
        damage = other.damage;
        Armor_Piercing = other.Armor_Piercing;
        target = other.target;
        scr_rest_disable(target);
        owner = other.owner;
        arrow = id;
        is_weapon = other.is_weapon;
        type = other.type;
        duration_change = other.duration_change;
        scr_audio_play_at(977);
        CRT = other.CRT;
    }
}

instance_destroy();

enum UnknownEnum
{
    Value_1 = 1
}
