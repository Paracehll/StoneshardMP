event_inherited();

if (instance_exists(target))
{
    save_counter = scr_tile_distance(target, target.target);
    event_user(5);
}
