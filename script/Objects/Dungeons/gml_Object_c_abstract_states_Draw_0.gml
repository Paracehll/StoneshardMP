if (sprite_exists(sprite_index))
{
    if (is_enemy_modificator)
    {
        if (global.GFX && shine != 0)
        {
            shader_set(sh_whiteblend);
            shader_set_uniform_f(white_col, shine);
            scr_drawSpriteClipped(sprite_index, image_index, x, y, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom, image_xscale, image_yscale, image_blend, image_alpha);
            shader_reset();
        }
        else
        {
            scr_drawSpriteClipped(sprite_index, image_index, x, y, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom, image_xscale, image_yscale, image_blend, image_alpha);
        }
        
        if (draw_duration && duration > 0)
            scr_drawTextClipped((x - sprite_xoffset) + sprite_width + 1, ((y - sprite_yoffset) + sprite_height) - 2, duration, 11, guiVisibleAreaBorderTop, guiVisibleAreaBorderBottom, 16777215, global.f_dmg, 2, 1);
        
        gml_Script_scr_he_draw_stack(true);
        
        if (have_stages)
        {
            var _scaleX = (1.5 * image_xscale) - (textTransform / 2);
            var _scaleY = (1.5 * image_yscale) - (textTransform / 2);
            scr_drawSpriteClipped(stage_sprite, stage - 1, (x - sprite_xoffset) + sprite_width + 1, (y - sprite_yoffset) + 2, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom, _scaleX, _scaleY, 16777215, textTransform);
        }
    }
    else
    {
        if (global.GFX && shine != 0)
        {
            shader_set(sh_whiteblend);
            shader_set_uniform_f(white_col, shine);
            draw_self();
            shader_reset();
        }
        else
        {
            draw_self();
        }
        
        if (draw_duration && duration > 0)
            scr_drawText((x - sprite_xoffset) + sprite_width + 1, ((y - sprite_yoffset) + sprite_height) - 2, duration, 16777215, 2, 1);
        
        gml_Script_scr_he_draw_stack(false);
        
        if (have_stages)
        {
            var _scaleX = (1.5 * image_xscale) - (textTransform / 2);
            var _scaleY = (1.5 * image_yscale) - (textTransform / 2);
            draw_sprite_ext(stage_sprite, stage - 1, (x - sprite_xoffset) + sprite_width, (y - sprite_yoffset) + 2, _scaleX, _scaleY, 0, c_white, textTransform);
        }
    }
}
