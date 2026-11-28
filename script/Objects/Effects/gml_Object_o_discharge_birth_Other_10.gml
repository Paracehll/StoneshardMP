if (instance_exists(point) && instance_exists(owner) && !is_execute)
    point = scr_shoot_target_miss(point, owner, owner.Spell_Hit_Chance + 10, false);

if (!is_execute)
{
    if (!instance_exists(point))
    {
        point = instance_create_depth(target_x, target_y, 0, o_attacked_target);
        first_target = point;
    }
}

event_inherited();
