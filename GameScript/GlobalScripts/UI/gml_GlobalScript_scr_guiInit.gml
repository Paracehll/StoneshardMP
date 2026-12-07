function scr_guiInit()
{
    if (object_is_ancestor(object_index, c_GUI))
    {
        guiParent = global.guiInitVarsArray[0];
        guiBaseParent = global.guiInitVarsArray[1];
        guiVisibleAreaParent = global.guiInitVarsArray[2];
        guiLayoutOffsetLeft = global.guiInitVarsArray[3];
        guiLayoutOffsetTop = global.guiInitVarsArray[4];
        guiLayoutOffsetX = 0;
        guiLayoutOffsetY = 0;
        guiPositionOffsetLeft = 0;
        guiPositionOffsetTop = 0;
        guiPositionPrecision = 1;
        guiVisibleAreaBorderLeft = -999999;
        guiVisibleAreaBorderTop = -999999;
        guiVisibleAreaBorderRight = 999999;
        guiVisibleAreaBorderBottom = 999999;
        guiName = object_get_name(object_index);
        guiInited = true;
        guiDestroyed = false;
        guiCleanedUp = false;
        guiVisible = visible;
        guiVisibility = visible;
        guiWidth = 0;
        guiHeight = 0;
        guiType = -4;
        
        if (object_is_ancestor(object_index, o_guiContainer))
            guiType = 0;
        else if (object_is_ancestor(object_index, o_guiInteractive))
            guiType = 1;
        else if (object_is_ancestor(object_index, o_guiSimple))
            guiType = 2;
        else
            show_error_message("GUI ERROR", "Script guiInit - instance " + object_get_name(object_index) + " with unknown type!");
    }
}
