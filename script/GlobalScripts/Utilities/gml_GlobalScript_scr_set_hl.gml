function scr_set_hl(arg0 = -4, arg1 = 16777215, arg2 = make_color_rgb(194, 2, 2), arg3 = make_color_rgb(254, 228, 108))
{
    if (arg0 < 0)
    {
        arg0 = __asset_get_index(string(sprite_get_name(sprite_index) + "_hl"));
        
        if (arg0 == -1)
            arg0 = -4;
        else
            sprite_set_offset(arg0, sprite_get_xoffset(sprite_index), sprite_get_yoffset(sprite_index));
    }
    
    sprlight = arg0;
    highlightBlendColor = arg1;
    highlightAttackBlendColor = arg2;
    highlightInspectBlendColor = arg3;
    shaderHighlight = sprlight == -4;
}
