if (!global.UI_is_on)
    exit;

image_blend = c_white;

if (instance_exists(o_player))
{
    if (!select)
    {
        var kd = scr_get_value_Dmap(skill, "KD");
        var state = kd > 0;
        
        if (state)
            image_blend = c_gray;
        
        if (is_enemy_skill)
        {
            if (kd > 900)
            {
                image_blend = c_white;
                shader_set(shd_grayscale);
            }
            
            scr_drawSpriteClipped(sprite_index, image_index, x, y, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom, image_xscale, image_yscale, image_blend, image_alpha);
            
            if (kd > 900)
                shader_reset();
            
            if (state && kd < 900)
                scr_drawTextClipped(x, y, round(kd), 11, guiVisibleAreaBorderTop, guiVisibleAreaBorderBottom, 16777215, global.f_dmg, 1, 1);
        }
        else
        {
            if (global.GFX && diss != 0)
            {
                shader_set(sh_whiteblend);
                shader_set_uniform_f(white_col, diss);
                draw_self();
                shader_reset();
            }
            else
            {
                draw_self();
            }
            
            if (can_pick || enter)
                draw_sprite_ext(s_skillhl, 0, x, y, 1, 1, 0, c_white, 0.085);
            
            if (yscale > 0)
                draw_sprite_ext(s_blackSkill, 0, x, y + 12, 1, yscale, 0, c_white, 0.8);
            
            if (state)
                scr_drawText(x + 0.5, y + 0.5, round(kd), 16777215, 1, 1);
            
            if (is_activate)
            {
                draw_sprite_ext(s_selected_skill, shine_frame, x, y, 1, 1, 0, c_white, 0.85);
                shine_frame++;
            }
        }
        
        yscale = lerp(yscale, KD / maxKD, 0.3);
    }
    else
    {
        draw_self();
    }
}
