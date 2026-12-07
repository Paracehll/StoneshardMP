function scr_lightGetColorDepth(arg0 = 0)
{
    return clamp(floor((abs(depth) - global.cameraY) + 1000) + arg0, 0, 65535);
}
