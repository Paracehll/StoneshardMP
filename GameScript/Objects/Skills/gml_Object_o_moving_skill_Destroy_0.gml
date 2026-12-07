event_inherited();

with (owner)
    movingIsDone = true;

if (is_player(owner))
{
    with (o_Bandit)
    {
        if (visible && state == "attack" && scr_tile_distance(id, 5376) >= 3)
        {
            if (scr_tile_distance_xy(x, y, other.player_x, other.player_y) == 1)
            {
                scr_random_speech("chargeBandit", -4, id);
                break;
            }
        }
    }
    
    if (is_noise_produce)
    {
        var _factor = scr_tile_distance_xy(start_grid_x, start_grid_y, owner.grid_x, owner.grid_y, true);
        scr_noise_produce(math_round(scr_noise_moving() * _factor), start_grid_x, start_grid_y);
    }
}
