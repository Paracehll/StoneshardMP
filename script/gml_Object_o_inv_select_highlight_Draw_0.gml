with (owner)
{
    var _selectX = global.guiMouseX + select_offset_x;
    var _selectY = global.guiMouseY + select_offset_y;
    
    if (draw_back != other.draw_back_previous)
    {
        highlight_alpha = 0;
        other.draw_back_previous = draw_back;
    }
    
    if (draw_back)
    {
        if (highlight_index != -1)
            draw_sprite_ext(s_inv_highlight, highlight_index, x, y, image_xscale, image_yscale, 0, c_white, highlight_alpha);
        
        highlight_alpha = lerp(highlight_alpha, 0.2, 0.4);
    }
}
