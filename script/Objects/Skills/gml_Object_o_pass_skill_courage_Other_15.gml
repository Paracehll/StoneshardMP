event_inherited();

if (!global.contrattack && instance_exists(o_player) && o_player.force_attack && scr_is_weapon_type_any_hand("2hsword"))
{
    if (instance_exists(target) && (target.HP - damage) < 1 && object_is_ancestor(target.object_index, o_unit))
    {
        with (o_skill_feint_swing)
        {
            if (last_activated)
            {
                scr_set_kd(skill, "KD", 0);
                
                with (owner_skill)
                    scr_set_kd(skill, "KD", 0);
            }
        }
        
        with (o_skill_arc_cleave)
        {
            if (last_activated)
            {
                scr_set_kd(skill, "KD", 0);
                
                with (owner_skill)
                    scr_set_kd(skill, "KD", 0);
            }
        }
        
        with (o_skill_heroic_charge)
        {
            if (last_activated)
            {
                scr_set_kd(skill, "KD", 0);
                
                with (owner_skill)
                    scr_set_kd(skill, "KD", 0);
            }
        }
    }
    else
    {
        var _count = 0;
        
        with (o_enemy)
        {
            if (scr_tile_distance(id, 5376) == 1)
                _count++;
        }
        
        repeat (_count)
            scr_temp_effect_update(object_index, 5376, "Weapon_Damage", 5, 4, 3, false);
    }
}
