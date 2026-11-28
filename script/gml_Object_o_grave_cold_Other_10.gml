scr_damage_init();

if (instance_exists(owner) && instance_exists(target))
{
    Unholy_Damage = 9;
    Frost_Damage = 9;
    event_inherited();
    
    if (instance_exists(o_player))
    {
        if (!disable)
        {
            var _middle = is_middle;
            
            if (_middle)
            {
                with (o_skill_aoe_zone)
                    direct_angle = other.direct_angle;
            }
            
            with (owner)
                diss -= 65;
            
            with (instance_create_depth(target.x, target.y, 0, o_grave_cold_spellimpact))
            {
                angle = other.direct_angle;
                owner = other.owner;
                
                if (_middle)
                    sprite_index = s_gravecold_hitmain;
                
                image_angle = angle;
                scr_set_lt();
            }
            
            if (target.object_index != o_skill_aoe_zone && target.object_index != o_attacked_target)
            {
                if (scr_chance_value((70 + owner.WIL) - target.Knockback_Resistance))
                    scr_effect_create(5922, 2, target, owner);
                
                scr_temp_incr_atr("FMB", 25, 2, target, target);
                scr_temp_incr_atr("MP_Restoration", -25, 2, target, target);
            }
        }
    }
}
