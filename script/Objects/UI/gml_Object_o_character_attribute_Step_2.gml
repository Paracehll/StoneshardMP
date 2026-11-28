event_inherited();

if (active && updateValue)
{
    if (instance_exists(o_player))
    {
        var _buffParam = 0;
        
        with (o_player)
            _buffParam = scr_buff_param(other.attributeKey);
        
        attributeValue = max(0, math_round(scr_atr(attributeKey) + scr_inv_param(attributeKey) + _buffParam + global.magalomania_value));
        
        if (scr_atr("AP") && scr_atr(attributeKey) < 30)
            textAreaWidth = image_xscale - buttonWidth;
        else
            textAreaWidth = image_xscale;
    }
}
