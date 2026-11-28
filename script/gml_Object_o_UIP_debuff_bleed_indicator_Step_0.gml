event_inherited();

if (instance_exists(parent))
{
    var bleeding;
    
    with (parent)
        bleeding = scr_instance_exists_in_list(6043);
    
    if (!bleeding)
        instance_destroy();
    
    if (global.bleedIndicator && parent.visible && (parent.HP != parent.max_hp || always_visible))
        visible = true;
    else
        visible = false;
}
else
{
    instance_destroy();
}
