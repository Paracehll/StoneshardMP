function scr_inventory_container_cells_clear(arg0, arg1)
{
    with (arg1)
    {
        scr_guiContainerChildrenDestroy(id);
        rows = 0;
        image_xscale = 0;
        image_yscale = 0;
    }
}
