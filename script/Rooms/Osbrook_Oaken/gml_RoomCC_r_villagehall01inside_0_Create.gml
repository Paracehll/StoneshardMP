treshold = 0.75;
final_generation = true;
rgba[0] = 0.104;
rgba[1] = 0.113;
rgba[2] = 0.14;
rgba[3] = 1;

with (o_wall)
{
    if (edge_draw)
        wallgrid_add(x / 26, (y / 26) - 1, 1);
    
    wallgrid_add(x / 26, y / 26, 1);
}

with (o_door)
    wallgrid_add(x / 26, y / 26, 1);

inhouse = true;
