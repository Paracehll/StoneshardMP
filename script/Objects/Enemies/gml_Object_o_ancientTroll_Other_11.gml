event_inherited();

if (skill == "Rock_Toss")
{
    var _shifty = choose(26, 0, -26);
    var _xx = 0;
    var _yy = 0;
    
    with (o_skill_aoe_zone)
    {
        if (main_owner == other.id)
        {
            visible = false;
            is_visisble_lock = true;
            image_xscale = 1;
            image_yscale = 1;
            x = other.target.x + shift_x;
            y = other.target.y + shift_y + _shifty;
            _xx = other.target.x;
            _yy = other.target.y + _shifty;
        }
    }
    
    instance_create_depth(_xx, _yy, 0, o_troll_rock_aoe_inducator);
}

if (skill == "Shockwave")
{
    with (o_skill_aoe_zone)
    {
        if (main_owner == other.id)
        {
            visible = false;
            is_visisble_lock = true;
            image_xscale = 1;
            image_yscale = 1;
        }
    }
}
