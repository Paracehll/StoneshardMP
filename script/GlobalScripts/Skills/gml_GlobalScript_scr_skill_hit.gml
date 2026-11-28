function scr_skill_hit(arg0 = -4, arg1 = 1, arg2 = 1)
{
    if (instance_exists(other.target))
    {
        with (scr_hit_deformation(other.target, 5660))
        {
            depth -= 10;
            
            if (arg0 != -4)
            {
                sprite_index = arg0;
                scr_set_lt();
                image_xscale = arg1;
                visible = true;
                image_speed = arg2;
            }
            
            return id;
        }
    }
}
