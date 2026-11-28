if (instance_exists(target))
{
    with (owner)
    {
        with (scr_hit_deformation(other.target, 5664))
        {
            sprite_index = s_rapture_skill;
            image_speed = 1;
        }
        
        scr_skill_attack();
    }
}

event_inherited();
