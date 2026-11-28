function scr_getNpcSpriteDialoguePoint(arg0)
{
    var _lendthX = (arg0.bbox_right - arg0.bbox_left) / 2;
    var _luftX = arg0.draw_x - arg0.x;
    var _x = arg0.bbox_left + _lendthX + _luftX;
    var _luftY = arg0.draw_y - arg0.y;
    var _y = arg0.bbox_top + _luftY;
    return [_x, _y];
}
