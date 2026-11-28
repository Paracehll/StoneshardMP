function scr_container_create(arg0, arg1 = global.guiBaseContainerSideCenter, arg2 = true)
{
    var _container = scr_guiCreateContainer(arg1, arg0);
    
    with (_container)
    {
        parent = other.id;
        name = scr_id_get_name(parent);
        hasOwner = parent.hasOwner;
        
        if (arg2)
            event_user(0);
    }
    
    return _container;
}

function scr_create_craft_menu()
{
    if (!instance_exists(o_craftingConsumsMenu))
    {
        with (scr_guiCreateContainer(global.guiBaseContainerSideLeft, 2016))
        {
            parent = other.id;
            event_user(1);
        }
    }
}
