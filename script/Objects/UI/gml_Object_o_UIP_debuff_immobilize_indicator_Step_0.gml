event_inherited();

if (instance_exists(parent))
{
    var _x_shift = 0;
    var immob, immob_spec;
    
    with (parent)
    {
        immob = scr_instance_exists_in_list(5922);
        immob_spec = scr_instance_exists_in_list(5923);
        _x_shift += ((instance_exists(o_UIP_debuff_bleed_indicator) == 1) ? -10 : 0);
    }
    
    if (!immob && !immob_spec)
        instance_destroy();
    
    if (global.immobIndicator && parent.visible && (parent.HP != parent.max_hp || always_visible))
        visible = true;
    else
        visible = false;
    
    x = parent.draw_x + _x_shift;
}
else
{
    instance_destroy();
}
