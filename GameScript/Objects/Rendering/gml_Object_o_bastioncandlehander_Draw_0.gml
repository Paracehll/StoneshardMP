event_inherited();
var _candleOffsetX = stX - xstart;
var _candleOffsetY = stY - ystart;

for (var _i = 0; _i < candlesArrayLength; _i++)
{
    with (candlesArray[_i])
    {
        x = xstart + _candleOffsetX;
        y = ystart + _candleOffsetY;
    }
}
