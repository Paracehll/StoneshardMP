function scr_unit_highlight_update(arg0)
{
    if (isVisible && scr_unit_highlight_has())
    {
        var _color = highlightBlendColor;
        
        if (arg0 == 2)
            _color = highlightInspectBlendColor;
        else if (arg0 == 1)
            _color = highlightAttackBlendColor;
        
        if (highlight_effect_id == -4)
            highlight_effect_id = scr_onUnitEffectCreate(id, 8478, -101);
        
        with (highlight_effect_id)
        {
            highlightSpriteIndex = other.sprlight;
            highlightImageIndex = other.image_index;
            image_blend = _color;
        }
    }
    else if (highlight_effect_id != -4)
    {
        highlight_effect_id = scr_onUnitEffectDestroy(highlight_effect_id, false);
    }
}
