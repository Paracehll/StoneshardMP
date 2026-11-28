if (!collision_circle(x + 13, y + 13, 130, o_torch, 0, 0))
{
    var chance = 20;
    var l_y = 9;
    var l_x = 0;
    
    if (edge_draw)
        instance_create_depth(x + 13 + l_x, (y + 13) - l_y, 0, o_torch);
    
    if (scr_chance_value(chance, 1) && image_index == 13)
        instance_create_depth(x + 26 + 2, y - l_y, 0, o_torch_left);
    
    if (scr_chance_value(chance, 1) && image_index == 14)
        instance_create_depth(x - 3, y - l_y, 0, o_torch_right);
}
