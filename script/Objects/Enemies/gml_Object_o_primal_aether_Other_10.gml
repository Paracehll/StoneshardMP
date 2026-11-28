scr_damage_init();
target = scr_tile_get_instance(x, y, 0, 0);

if (target == owner)
    target = -4;

if (target)
{
    with (object_index)
    {
        if (id != other.id)
            array_push(target_array, other.target);
    }
    
    var _length = array_length(target_array);
    
    for (var i = 0; i < _length; i++)
    {
        if (target == target_array[i])
        {
            target = -4;
            break;
        }
    }
}

if (instance_exists(owner) && instance_exists(target))
{
    Unholy_Damage = 12;
    Arcane_Damage = 12;
    Sacred_Damage = 12;
    Knockback_Chance = 125;
    Daze_Chance = 75;
    Armor_Piercing = 80;
    Stun_Chance = 100;
    scr_skill_damage();
    event_inherited();
    
    if (instance_exists(target) && object_is_ancestor(target.object_index, o_unit))
    {
        if (scr_chance_value(Knockback_Chance - target.Knockback_Resistance))
            scr_cast_knockback(owner, target);
        
        if (scr_chance_value(Stun_Chance - target.Stun_Resistance))
            scr_effect_create(5918, 2, target, owner);
        else if (scr_chance_value(Daze_Chance - target.Stun_Resistance))
            scr_effect_create(5920, 2, target, owner);
        
        with (target)
        {
            scr_animationCreate(x, y, 203, depth - 1, false, true, false);
            
            if (stats_is_change)
            {
                scr_atr_calc(id);
                stats_is_change = false;
                
                with (o_skill_ico)
                    event_user(15);
            }
        }
    }
}

sprite_index = s_chaos_warning_end;
scr_set_lt();
