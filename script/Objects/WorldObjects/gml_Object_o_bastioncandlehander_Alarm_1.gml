if (image_xscale > 0)
{
    candlesArray[0] = instance_create_depth(x - 5, y - 30, 0, o_candlefire);
    candlesArray[1] = instance_create_depth(x, y - 33, 0, o_candlefire);
    candlesArray[2] = instance_create_depth(x + 5, y - 35, 0, o_candlefire);
}
else
{
    candlesArray[0] = instance_create_depth(x - 6, y - 35, 0, o_candlefire);
    candlesArray[1] = instance_create_depth(x - 1, y - 33, 0, o_candlefire);
    candlesArray[2] = instance_create_depth(x + 4, y - 30, 0, o_candlefire);
}

candlesArrayLength = 3;
var _id = id;

for (var _i = 0; _i < candlesArrayLength; _i++)
{
    with (candlesArray[_i])
    {
        owner = _id;
        depth = _id.depth - 1;
        light.alpha /= 2;
        light.light_is_active = false;
    }
}
