var _xx = x - sprite_xoffset - ((1 * image_xscale) < 0);
var _yy = y - sprite_yoffset;
candlesArrayLength = array_length(candleArrayX);

for (var _i = 0; _i < candlesArrayLength; _i++)
{
    candlesArray[_i] = instance_create_depth(_xx + (candleArrayX[_i] * image_xscale), _yy + candleArrayY[_i], 0, o_candlefire);
    
    with (candlesArray[_i])
    {
        owner = other.id;
        depth = other.depth - 1;
        light.alpha /= 2;
        light.is_light_to_remove_from_array = true;
    }
}
