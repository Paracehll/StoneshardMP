scr_damage_init();
target = scr_tile_get_instance(x, y, 0, 0);

if (instance_exists(owner) && instance_exists(target))
{
    if (target == owner)
        exit;
    
    Piercing_Damage = 28;
    Unholy_Damage = 12;
    Armor_Piercing = 60;
    
    with (target)
        Body_Part_target = scr_choose_body_part(choose("tors", "rlegs", "legs"));
    
    event_inherited();
    
    if (is_hit)
    {
        with (target)
        {
            if (object_is_ancestor(object_index, o_unit))
            {
                if (scr_chance_value(100 - Stun_Resistance))
                    scr_effect_create(5922, 2, id, other.owner);
                
                var _resistance = scr_get_body_resistance(id, Body_Part_target);
                
                if (scr_chance_value(100 - _resistance))
                    scr_bleedChange(id, Body_Part_target, irandom_range(5, 8), _resistance, other.owner);
                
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
}
