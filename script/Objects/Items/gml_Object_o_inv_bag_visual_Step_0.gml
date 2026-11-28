if (!instance_exists(o_inventory))
{
    instance_destroy();
}
else
{
    var _open = variable_global_exists("extra_slot_open") && global.extra_slot_open;
    visible = _open;
    image_xscale = _open;
    image_yscale = _open;
    image_alpha = _open;
    
    if (_open)
        sprite_index = extra_slot_real_sprite;
}
