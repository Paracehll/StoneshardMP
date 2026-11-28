function scr_item_select_can_place(arg0)
{
    var _canPlace = 0;
    
    switch (arg0)
    {
        case 4748:
        case 4753:
        case 2074:
            _canPlace += place_meeting(x, y, arg0);
            break;
        
        case 4749:
        case 2464:
            var _borderLeft = -1;
            var _borderTop = -1;
            var _borderRight = -1;
            var _borderBottom = -1;
            
            with (arg0)
            {
                with (itemsContainer)
                {
                    _borderLeft = x;
                    _borderTop = y;
                    _borderRight = _borderLeft + guiVisibleAreaWidth;
                    _borderBottom = _borderTop + guiVisibleAreaHeight;
                }
                
                with (other.id)
                    _canPlace += scr_isInBoundsBBox(_borderLeft, _borderTop, _borderRight, _borderBottom);
            }
            
            break;
    }
    
    return _canPlace > 0;
}
