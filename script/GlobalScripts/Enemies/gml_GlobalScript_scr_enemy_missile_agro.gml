function scr_enemy_missile_agro(arg0 = false)
{
    if (!arg0)
        arg0 = is_player(owner);
    
    with (o_enemy)
    {
        if (visible && state == "idle" && arg0 && scr_tile_distance_native(id, other.id) <= 2 && object_is_ancestor(object_index, o_bird_parent))
        {
            if (!is_flying)
            {
                direction = point_direction(x, y, noise_x, noise_y) + 180;
                event_user(1);
            }
        }
    }
}
