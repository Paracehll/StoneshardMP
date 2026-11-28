if (instance_exists(target))
{
    with (owner)
    {
        scr_hit_deformation(other.target, 5660);
        scr_skill_attack();
    }
}

event_inherited();
