function scr_or_patern()
{
    var _x = argument[0];
    var _y = argument[1];
    var _occupied = false;
    
    if (scr_pat_prototype(_x, _y, -1, -1) || scr_pat_prototype(_x, _y, 0, -1) || scr_pat_prototype(_x, _y, 1, -1) || scr_pat_prototype(_x, _y, -1, 0) || scr_pat_prototype(_x, _y, 0, 0) || scr_pat_prototype(_x, _y, 1, 0) || scr_pat_prototype(_x, _y, -1, 1) || scr_pat_prototype(_x, _y, 0, 1) || scr_pat_prototype(_x, _y, 1, 1))
        _occupied = true;
    
    return _occupied;
}
