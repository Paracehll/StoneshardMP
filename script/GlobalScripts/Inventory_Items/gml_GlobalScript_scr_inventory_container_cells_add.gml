function scr_inventory_container_cells_add(arg0, arg1, arg2, arg3 = false)
{
    with (arg1)
    {
        var _ownerID = arg0.id;
        var _row = rows;
        var _column = 0;
        var _childrenCount = guiChildrenCount;
        
        for (var _i = 0; _i < arg2; _i++)
        {
            for (var _j = 0; _j < columns; _j++)
            {
                var _cell = scr_guiCreateContainer(id, 4767, depth - 1);
                
                with (_cell)
                {
                    guiVisibility = arg3;
                    owner = _ownerID;
                    row = _row + _i;
                    column = _column + _j;
                    index = _childrenCount;
                    scr_guiSizeUpdate(id, sprite_width, sprite_height);
                }
                
                _childrenCount++;
            }
        }
        
        rows += arg2;
        scr_guiVisibleUpdate(id, arg3);
        scr_guiContainerRebuild(id);
        scr_guiContainerUpdate(id);
        image_xscale = guiWidth;
        image_yscale = guiHeight;
    }
}
