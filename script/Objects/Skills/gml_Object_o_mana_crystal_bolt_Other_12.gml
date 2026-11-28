if (!is_created)
{
    if (count_of_bolts)
    {
        is_created = true;
        count_of_bolts--;
        
        with (instance_create_depth(xstart, ystart, 0, object_index))
        {
            owner = other.owner;
            damage = other.damage;
            is_crit = other.is_crit;
            name = other.name;
            target_array = other.target_array;
            count_of_bolts = other.count_of_bolts;
            target = scr_shoot_target_miss(target_array[count_of_bolts], owner, 75 - owner.Miscast_Chance, false);
            var _pointCenter = scr_findMaskCenter(target);
            direction = point_direction(x, y, _pointCenter[0], _pointCenter[1]);
        }
    }
}
