function scr_skill_create_impact(arg0, arg1, arg2 = -4)
{
    with (instance_create_depth(x, y, 0, o_spellimpact))
    {
        owner = other.owner;
        
        if (arg2 != -4)
        {
            sprite_index = arg2;
            scr_set_lt();
        }
        
        return id;
    }
    
    return -4;
}
