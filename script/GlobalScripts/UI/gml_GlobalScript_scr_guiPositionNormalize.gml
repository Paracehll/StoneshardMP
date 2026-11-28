function scr_guiPositionNormalize(arg0, arg1 = 1)
{
    arg1 *= global.cameraScale;
    arg0 *= arg1;
    return (sign(arg0) * floor(abs(arg0) + 0.5)) / arg1;
}
