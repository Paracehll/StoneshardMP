if (!global.UI_is_on)
    instance_destroy();

depth = -11025;
owner = -4;
text = "N/A";
textColor = 16777215;
hover = false;
bgColorDefault = 0;
bgColorHover = make_color_rgb(116, 116, 115);
bgAlphaDefault = 0.4;
bgAlphaHover = 0.6;
image_xscale = 0;
image_yscale = 0;
width = 0;
height = 0;
spaceX = 1;
spaceY = 0;
scr_cursorInteractionSpriteGeneric(2136, 0, function(arg0)
{
    if (instance_exists(owner))
        return scr_cursor_get_sprite(owner, arg0);
    
    return arg0;
});
