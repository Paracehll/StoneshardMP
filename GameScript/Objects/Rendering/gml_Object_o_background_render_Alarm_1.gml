if (depth == 135)
{
    var _buffer = surface_create(room_width, room_height);
    surface_set_target(_buffer);
    var lay_id = layer_get_id("Watertiles");
    var map_id = layer_tilemap_get_id(lay_id);
    draw_tilemap(map_id, 0, 0);
    
    with (c_rdirt)
    {
        if (sprite_index)
            draw_self();
    }
    
    with (c_grassprite)
    {
        if (sprite_index)
            draw_self();
    }
    
    with (c_road)
    {
        if (sprite_index)
            draw_self();
    }
    
    with (o_barrier)
    {
        if (sprite_index)
            draw_self();
    }
    
    with (c_rivershore)
    {
        if (sprite_index)
            draw_self();
    }
    
    with (c_rdirt_sea)
    {
        if (sprite_index)
            draw_self();
    }
    
    with (o_smallwall)
    {
        if (sprite_index)
            draw_self();
    }
    
    with (c_carpet)
    {
        if (sprite_index)
            draw_self();
    }
    
    __surface_reset_target();
    surface_save(_buffer, "location.png");
    surface_free(_buffer);
}
