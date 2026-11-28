if (turns > 0)
    diss = lerp(diss, 1, 0.3);
else if (diss < 0.01)
    instance_destroy();
else
    diss = lerp(diss, 0, 0.3);

if (!scr_isInFog(x, y, false, true))
    instance_destroy();

if (!scr_pat_prototype(targetX, targetY))
{
    var _spd = 9;
    x = scr_approach(x, targetX, _spd);
    y = scr_approach(y, targetY, _spd);
}
