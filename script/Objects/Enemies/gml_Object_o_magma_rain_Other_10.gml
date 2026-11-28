scr_damage_init();
var dmg = damage;
damage = 0;

if (instance_exists(owner))
{
    if (!disable)
    {
        with (instance_create_depth(x, y, 0, o_magma_rain_impact))
        {
            angle = other.angle;
            owner = other.owner;
            is_crit = other.is_crit;
            damage = dmg;
            target = other.target;
            name = other.name;
            blend = make_colour_rgb(231, 137, 22);
            image_angle = random_range(-15, 15);
        }
    }
}
