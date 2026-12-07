function scr_item_attach_to_cell(arg0, arg1)
{
    with (arg0)
    {
        if (arg1 != -4)
        {
            depth = arg1.depth - 1;
            scr_guiContainerChildAdd(arg1, arg0);
            scr_guiContainerRebuild(arg1);
            scr_guiContainerUpdate(arg1);
            scr_item_cells_update(arg0, true);
        }
    }
}
