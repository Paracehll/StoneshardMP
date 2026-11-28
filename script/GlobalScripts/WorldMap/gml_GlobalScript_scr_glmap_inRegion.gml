function scr_glmap_inRegion(arg0, arg1)
{
    var gridX = arg0 div 52;
    var gridY = arg1 div 52;
    var startX = global.border_tl.x;
    var startY = global.border_tl.y;
    var endX = global.border_dr.x;
    var endY = global.border_dr.y;
    
    if (gridX >= startX && gridX < endX && gridY >= startY && gridY < endY)
        return true;
    else
        return false;
}
