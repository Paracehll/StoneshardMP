event_inherited()
if instance_exists(parent)
{
    with (parent)
        var bleeding = scr_instance_exists_in_list(o_db_bleed_parent)
    if (!bleeding)
        instance_destroy()
    if (global.bleedIndicator && parent.visible && (parent.HP != parent.max_hp || always_visible))
        visible = true
    else
        visible = false
}
else
    instance_destroy()
