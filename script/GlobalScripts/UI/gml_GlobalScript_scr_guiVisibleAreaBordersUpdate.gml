function scr_guiVisibleAreaBordersUpdate(arg0)
{
    with (arg0)
    {
        if (guiVisibleAreaParent == -4)
        {
            guiVisibleAreaBorderLeft = -999999;
            guiVisibleAreaBorderTop = -999999;
            guiVisibleAreaBorderRight = 999999;
            guiVisibleAreaBorderBottom = 999999;
        }
        else
        {
            guiVisibleAreaBorderLeft = guiVisibleAreaParent.x;
            guiVisibleAreaBorderTop = guiVisibleAreaParent.y;
            guiVisibleAreaBorderRight = guiVisibleAreaBorderLeft + guiVisibleAreaParent.guiVisibleAreaWidth;
            guiVisibleAreaBorderBottom = guiVisibleAreaBorderTop + guiVisibleAreaParent.guiVisibleAreaHeight;
        }
    }
}
