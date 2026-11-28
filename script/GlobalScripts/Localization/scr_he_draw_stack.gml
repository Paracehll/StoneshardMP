function scr_he_draw_stack(arg0)
{
    if (gml_Script_scr_he_mode() == 2 || !variable_instance_exists(id, "he_stack") || he_stack < 2 || !sprite_exists(stage_sprite))
        exit;
    
    var _f = min(he_stack, sprite_get_number(stage_sprite)) - 1;
    
    if (arg0)
        scr_drawSpriteClipped(stage_sprite, _f, (x - sprite_xoffset) + sprite_width + 1, (y - sprite_yoffset) + 2, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom, image_xscale, image_yscale, 16777215, 1);
    else
        draw_sprite_ext(stage_sprite, _f, (x - sprite_xoffset) + sprite_width, (y - sprite_yoffset) + 2, image_xscale, image_yscale, 0, c_white, 1);
}
