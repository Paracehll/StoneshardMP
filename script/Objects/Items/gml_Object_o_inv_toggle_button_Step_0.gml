if (!instance_exists(o_inventory))
{
    instance_destroy();
}
else
{
    var _show = !(variable_global_exists("extra_slot_open") && global.extra_slot_open);
    visible = _show;
    image_xscale = _show;
    image_yscale = _show;
    image_alpha = _show;
}
