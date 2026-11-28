function astar_grid_draw(arg0)
{
    draw_set_alpha(0.3);
    
    for (var i = 0; i < arg0.width; i++)
    {
        for (var j = 0; j < arg0.height; j++)
        {
            var color = 65280;
            var write_value = false;
            
            if (ds_grid_get(arg0.grid, i, j) == 1000000)
            {
                color = 255;
            }
            else if (ds_grid_get(arg0.grid, i, j) != 2)
            {
                write_value = true;
                color = 32768;
            }
            
            draw_set_color(color);
            draw_rectangle(i * arg0.cell_width, j * arg0.cell_height, (i * arg0.cell_width) + arg0.cell_width, (j * arg0.cell_height) + arg0.cell_height, false);
            
            if (write_value)
            {
                draw_set_color(c_black);
                draw_text(i * arg0.cell_width, j * arg0.cell_height, string(ds_grid_get(arg0.grid, i, j)));
            }
        }
    }
    
    draw_set_alpha(1);
    draw_set_color(c_white);
}
