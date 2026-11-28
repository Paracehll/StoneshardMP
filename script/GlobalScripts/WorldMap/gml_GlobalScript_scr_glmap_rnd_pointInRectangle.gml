function scr_glmap_rnd_pointInRectangle(arg0, arg1, arg2)
{
    var halfRadius = arg0 div 2;
    var minX = arg1 - halfRadius;
    var maxX = arg1 + halfRadius;
    var minY = arg2 - halfRadius;
    var maxY = arg2 + halfRadius;
    var rndX = irandom_range(minX, maxX);
    var rndY = irandom_range(minY, maxY);
    return new Vector2(rndX, rndY);
}
