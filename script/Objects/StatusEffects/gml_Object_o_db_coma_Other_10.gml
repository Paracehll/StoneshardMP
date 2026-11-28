with (target)
{
    ds_map_replace(other.data, "EVS", -EVS);
    ds_map_replace(other.data, "CTA", -CTA);
    ds_map_replace(other.data, "PRR", -PRR);
}

if (is_player(target))
{
    shine = 200;
    
    if (scr_chance_value(3 + (1.5 * VIT)))
        instance_destroy();
}
