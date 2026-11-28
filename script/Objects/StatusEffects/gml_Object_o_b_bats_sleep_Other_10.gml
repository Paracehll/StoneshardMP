event_inherited();

if (stage == max_stage && instance_exists(target))
{
    if (instance_exists(target) && (scr_tile_distance(target, 5376) < (target.VSN - 2) || target.is_noise_hearing))
    {
        damage = 0;
        event_user(1);
    }
}
else if (stage <= 0)
{
    event_user(4);
}
else
{
    stage--;
}
