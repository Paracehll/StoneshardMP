event_inherited();

if (instance_exists(parent))
{
    var _x_shift = 0;
    var stagger;
    
    with (parent)
    {
        stagger = scr_instance_exists_in_list(5917);
        _x_shift += ((instance_exists(o_UIP_debuff_immobilize_indicator) == 1) ? -10 : 0);
        _x_shift += ((instance_exists(o_UIP_debuff_bleed_indicator) == 1) ? -10 : 0);
    }
    
    if (!stagger)
        instance_destroy();
    
    if (global.staggIndicator && parent.visible && (parent.HP != parent.max_hp || always_visible))
        visible = true;
    else
        visible = false;
    
    x = parent.draw_x + _x_shift;
}
else
{
    instance_destroy();
}
