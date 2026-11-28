if (!is_execute)
{
    first_target = point;
    
    if (instance_exists(point) && instance_exists(owner) && !is_execute)
        point = scr_shoot_target_miss(point, owner, owner.Spell_Hit_Chance - 10, false);
    
    if (!instance_exists(point))
    {
        point = instance_create_depth(target_x, target_y, 0, o_attacked_target);
        first_target = point;
    }
}

if (!is_execute)
    scr_audio_play_at(choose(1981, 1982));

event_inherited();

with (spell)
{
    first_target = other.first_target;
    
    if (instance_exists(first_target))
    {
        target_x = first_target.x;
        target_y = first_target.y;
    }
}
