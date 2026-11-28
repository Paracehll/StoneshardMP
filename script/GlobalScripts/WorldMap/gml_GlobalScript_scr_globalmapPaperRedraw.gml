function scr_globalmapPaperRedraw(arg0, arg1)
{
    var _borderLeft = arg1[0];
    var _borderTop = arg1[1];
    var _borderRight = arg1[2];
    var _borderBottom = arg1[3];
    var _paperArrayLength = array_length(arg0);
    
    with (o_globalmapFogRender)
    {
        if (rectangle_in_rectangle(_borderLeft, _borderTop, _borderRight, _borderBottom, startGridX, startGridY, endGridX, endGridY) > 0)
        {
            paperTilesNewArray = [];
            
            for (var _i = 0; _i < _paperArrayLength; _i += 2)
            {
                var _gridX = arg0[_i];
                var _gridY = arg0[_i + 1];
                
                if (scr_isInBoundsPoint(_gridX, _gridY, startGridX, startGridY, endGridX, endGridY))
                    array_push(paperTilesNewArray, _gridX, _gridY);
            }
            
            if (array_length(paperTilesNewArray) > 0)
            {
                paperThreshold = 1;
                paperThresholdMax = 0;
            }
            
            surfaceRedraw = true;
        }
    }
}
