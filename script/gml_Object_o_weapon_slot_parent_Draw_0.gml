event_inherited();

if (instance_exists(children) && children.hands == 2)
{
    if (!children.haveAmmunitionSlot)
    {
        var _otherSlot = other_slot;
        
        with (children)
        {
            scr_qualityBgDraw(_otherSlot.x, _otherSlot.y, qualityBG);
            draw_sprite_ext(s_index, i_index, _otherSlot.x + draw_offset_x, _otherSlot.y + draw_offset_y, 1, 1, 0, c_white, 0.5);
        }
    }
}
