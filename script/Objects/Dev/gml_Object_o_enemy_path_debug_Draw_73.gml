with (owner)
{
    var _xx = ((other.x / 26) - xPreviousTurn) + VSN;
    var _yy = ((other.y / 26) - yPreviousTurn) + VSN;
    
    if (_xx < array_height_2d(tileArray) && _yy < array_length_2d(tileArray, 0) && _xx > 0 && _yy > 0)
    {
        if (tileArray[_xx][_yy] > 0)
            scr_drawText(other.x, other.y, tileArray[_xx][_yy]);
    }
}
