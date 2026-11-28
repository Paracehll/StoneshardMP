draw_sprite(sprite_index, 7, x, y);

for (var i = 6; i >= 0; i--)
{
    var wind_x = ((1.5 * (1 + cos(i + (current_time / 200)))) - (2.5 * (1 + cos(200 + (i / 2) + (current_time / 600))))) / 35;
    
    if (i == 0)
        draw_sprite_ext(sprite_index, i, x, y, 1 + (wind_x / 15), 1 + (wind_x / 15), wind_x * 3, c_white, 1);
    else
        draw_sprite_ext(sprite_index, i, x, y, 1 + (wind_x / 8), 1 + (wind_x / 8), wind_x * 3, c_white, 1);
}
