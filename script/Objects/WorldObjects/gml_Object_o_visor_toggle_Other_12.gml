if (image_index == 1)
    exit;

if (instance_exists(o_inv_head))
{
    with (o_inv_head.children)
    {
        if (visorSwitch != "1" && visorSwitch != "")
            scr_item_helm_toggle_visor();
        else
            exit;
    }
}

event_inherited();

with (object_index)
    is_activate = false;

with (o_aoe_range)
    is_change = false;
