if (is_enemy_skill)
{
    if (is_open)
    {
        scr_drawSpriteClipped(6965, 0, x, y, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom);
        
        if (passive)
            scr_drawSpriteClipped(sprite_index, image_index, x, y, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom, image_xscale, image_yscale, image_blend, image_alpha);
        else
            event_perform_object(o_skill, ev_draw, ev_draw_normal);
        
        if (enter)
            scr_drawSpriteClipped(6956, 0, x, y, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom, 1, 1, 16777215, 0.065);
    }
}
else if (is_lock)
{
    image_index = 1;
    image_blend = c_gray;
    draw_self();
    
    if (enter)
        draw_sprite_ext(s_skillhl, 0, x, y, 1, 1, 0, c_white, 0.065);
    
    image_blend = c_white;
    draw_sprite(s_lockedtier, 0, x + 1, y);
}
else
{
    var _SP = scr_atr("SP");
    image_index = 0;
    image_blend = c_white;
    
    if (!is_open)
    {
        if (!can_learn)
            image_index = 1;
        
        if (!can_learn || (can_learn && !_SP))
            image_blend = c_gray;
    }
    
    if (is_open)
    {
        draw_sprite(s_Askillframe, 0, guiParent.x + guiLayoutOffsetX, guiParent.y + guiLayoutOffsetY);
        
        if (select)
            draw_sprite(sprite_index, 0, guiParent.x + guiLayoutOffsetX, guiParent.y + guiLayoutOffsetY);
        
        if (passive)
            draw_self();
        else
            event_perform_object(o_skill, ev_draw, ev_draw_normal);
    }
    else
    {
        draw_self();
    }
    
    if (!is_open && can_learn && _SP)
        draw_sprite_ext(s_skillblink, current_time / 100, x, y, 1, 1, 0, c_white, 0.7);
    
    if (enter && (!is_open || passive))
        draw_sprite_ext(s_skillhl, 0, x, y, 1, 1, 0, c_white, 0.065);
}
