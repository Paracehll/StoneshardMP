scr_slotDelete(slotDirName);
instance_destroy(guiParent);

if (slotsContainer.guiChildrenCount == 0)
    instance_destroy(menu);
