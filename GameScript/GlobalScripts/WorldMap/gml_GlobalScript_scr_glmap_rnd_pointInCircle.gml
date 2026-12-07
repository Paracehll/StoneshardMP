function scr_glmap_rnd_pointInCircle(arg0, arg1, arg2)
{
    var r = arg0 * sqrt(random(1));
    var theta = random(1) * 2 * pi;
    var rndX = arg1 + (r * cos(theta));
    var rndY = arg2 + (r * sin(theta));
    return new Vector2(rndX, rndY);
}
