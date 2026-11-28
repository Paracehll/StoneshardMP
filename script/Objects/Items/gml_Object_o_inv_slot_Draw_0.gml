if (variable_global_exists("extra_back_slot_id") && global.extra_back_slot_id != -4 && instance_exists(global.extra_back_slot_id) && !global.extra_slot_open)
{
    if (id == global.extra_back_slot_id)
        exit;
    
    if (equipped_id != -4 && equipped_id == global.extra_back_slot_id)
        exit;
}

if (!sprite_exists(s_index))
{
    show_message(ds_map_find_value(data, "idName") + " not exist");
    show_message(ds_map_find_value(data, "Name") + " sprite not exist");
    scr_item_destroy();
    exit;
}

if (!empty && is_drawning)
{
    if (select)
    {
        event_user(9);
        draw_sprite(s_index, i_index, global.guiMouseX + select_offset_x, global.guiMouseY + select_offset_y);
    }
    else
    {
        if (global.GFX && (shine != 0 || sh_diss != 0))
        {
            shader_set(sh_whiteblend);
            shader_set_uniform_f(white_col, shine);
            draw_sprite_ext(sprite_index, 0, x, y, image_xscale, image_yscale, image_angle, image_blend, 1);
            scr_qualityBgDraw(x, y, qualityBG);
            event_user(9);
            shader_set_uniform_f(white_col, sh_diss);
            draw_sprite_ext(s_index, i_index, x + draw_offset_x, y + draw_offset_y, 1, 1, 0, c_white, image_alpha);
            shader_reset();
        }
        else
        {
            draw_sprite_ext(sprite_index, 0, x, y, image_xscale, image_yscale, image_angle, image_blend, 1);
            scr_qualityBgDraw(x, y, qualityBG);
            event_user(9);
            
            if (__is_undefined(i_index))
                show_message_async(object_get_name(object_index));
            else
                draw_sprite_ext(s_index, i_index, x + draw_offset_x, y + draw_offset_y, 1, 1, 0, c_white, image_alpha);
        }
        
        if (equipped_highlight_alpha > 0)
            draw_sprite_ext(s_inv_highlight, equipped_highlight_index, x, y, image_xscale, image_yscale, 0, c_white, equipped_highlight_alpha);
        
        var _icons_offset_x = 1;
        var _has_owner = ds_map_find_value_ext(data, "HasOwner", -4) == UnknownEnum.Value_2;
        var _identified = ds_map_find_value_ext(data, "identified", true);
        var _cursed = ds_map_find_value_ext(data, "is_cursed", false) && (equipped || _identified);
        var _wounded = equipped_id != -4 && equipped_id.wound_block;
        var _delivery = ds_map_find_value(data, "delivery_time");
        
        if (_has_owner)
        {
            draw_sprite_ext(s_stolen_inventory_icon, 0, x + _icons_offset_x, y + 1, 1, 1, 0, c_white, image_alpha);
            _icons_offset_x += (sprite_get_width(s_stolen_inventory_icon) + 4);
        }
        
        if (!_identified)
        {
            draw_sprite_ext(s_ico_undefined, 0, x + _icons_offset_x, y + 1, 1, 1, 0, c_white, image_alpha);
            _icons_offset_x += (sprite_get_width(s_ico_undefined) + 4);
        }
        
        if (_cursed)
        {
            draw_sprite_ext(s_ico_cursed, 0, x + _icons_offset_x, y + 1, 1, 1, 0, c_white, image_alpha);
            _icons_offset_x += (sprite_get_width(s_ico_cursed) + 4);
        }
        
        if (_wounded)
            draw_sprite(s_ico_wounded, 0, (x + sprite_width) - sprite_get_width(s_ico_wounded) - 1, y + 1);
        
        if (!__is_undefined(_delivery))
            draw_sprite(s_icon_delivery, 0, (x + sprite_width) - sprite_get_width(s_icon_delivery) - 1, y + 1);
        
        if (scr_inv_atr("bolt") != "")
        {
            var _bolt = ds_map_find_value(global.missleData, scr_inv_atr("bolt"));
            
            if (is_array(_bolt))
            {
                _bolt = _bolt[3];
                
                if (!__is_undefined(_bolt))
                    draw_sprite_ext(_bolt, 0, x + 1, (y + sprite_height) - sprite_get_height(_bolt), 1, 1, 0, c_white, image_alpha);
            }
        }
    }
}

if (!instance_exists(o_gui_context))
    equipped_highlight_alpha /= 1.25;

enum UnknownEnum
{
    Value_2 = 2
}
