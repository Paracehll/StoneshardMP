if (global.journalTabPrevious[global.journalMode] != -1)
{
    with (o_journalTabButton)
    {
        if (index == global.journalTabPrevious[global.journalMode])
        {
            is_activate = true;
            image_index = 0;
            break;
        }
    }
    
    global.journalButtonKeysArray[global.journalTabPrevious[global.journalMode]] = "N/A";
    
    with (o_journalButton)
    {
        if (active)
        {
            global.journalButtonKeysArray[global.journalTabPrevious[global.journalMode]] = key;
            break;
        }
    }
    
    with (leftScrollbarHorizontal)
        global.journalScrolledWidthLeftArray[global.journalTabPrevious[global.journalMode]] = scrolledWidth;
    
    with (leftScrollbarVertical)
        global.journalScrolledHeightLeftArray[global.journalTabPrevious[global.journalMode]] = scrolledHeight;
    
    with (rightScrollbarHorizontal)
        global.journalScrolledWidthRightArray[global.journalTabPrevious[global.journalMode]] = scrolledWidth;
    
    with (rightScrollbarVertical)
        global.journalScrolledHeightRightArray[global.journalTabPrevious[global.journalMode]] = scrolledHeight;
    
    global.journalTabPrevious[global.journalMode] = -1;
}
