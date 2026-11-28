if (!is_created)
{
    if (count_of_bolts)
    {
        is_created = true;
        count_of_bolts--;
        
        with (instance_create_depth(xstart, ystart, 0, object_index))
        {
            first_target = other.first_target;
            damage = other.damage;
            name = other.name;
            owner = other.owner;
            count_of_bolts = other.count_of_bolts;
            is_crit = other.is_crit;
            target_x = other.target_x;
            target_y = other.target_y;
            
            if (instance_exists(first_target))
                target = first_target;
            else
                target = scr_attack_tile_get_back_target(target_x, target_y);
            
            if (instance_exists(target) && instance_exists(owner))
            {
                var _target = target;
                var _hit_chance = owner.Spell_Hit_Chance - 10;
                
                with (owner)
                    _target = scr_shoot_target_miss(_target, id, _hit_chance, false);
                
                if (instance_exists(_target))
                    target = _target;
            }
            
            var _pointCenter = scr_findMaskCenter(target);
            direction = point_direction(x, y, _pointCenter[0], _pointCenter[1]);
        }
    }
}
