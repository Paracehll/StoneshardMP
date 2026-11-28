with (owner)
{
    var _xx = ((other.x / 26) - xPreviousTurn) + VSN;
    var _yy = ((other.y / 26) - yPreviousTurn) + VSN;
    
    if (array_height_2d(tileArrayDebug) > 0)
        show_message_async(tileArrayDebug[_xx][_yy]);
}
