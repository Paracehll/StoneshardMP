function scr_inventory_container_create(arg0, arg1, arg2 = 4769, arg3 = 0, arg4 = 0)
{
    var _container = -4;
    
    with (arg0)
    {
        _container = scr_guiCreateContainer(arg0, 2910, depth - 1, arg3, arg4, 1);
        
        with (_container)
        {
            sprite_index = s_point;
            image_xscale = 0;
            image_yscale = 0;
            owner = other.guiParent;
            index = other.guiChildrenCount - 1;
            contentType = arg2;
            rows = 0;
            columns = arg1;
            scr_guiContainerChildrenSpaceUpdate(id, 1, 1);
            scr_guiContainerSizeMaxUpdate(id, (columns * 27) - 1);
        }
        
        scr_guiContainerRebuild(id);
        scr_guiContainerUpdate(id);
    }
    
    return _container;
}
