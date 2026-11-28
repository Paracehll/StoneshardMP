function scr_dayNightInit()
{
    global.dayNightPeriodsArray = [[0, 2], [3, 5], [6, 7], [8, 8], [9, 14], [15, 17], [18, 20], [21, 23]];
    global.dayNightColorsArray = [[35, 38, 102], [35, 38, 102], [182, 112, 190], [149, 85, 159], [255, 255, 255], [255, 255, 255], [245, 188, 182], [217, 124, 102], [35, 38, 102]];
    global.dayNightGlmapColorsArray = [[62, 70, 187], [100, 106, 174], [182, 112, 190], [149, 85, 159], [255, 255, 255], [255, 255, 255], [245, 188, 182], [216, 124, 102], [62, 70, 187]];
    global.dayNightGlmapSaturation = 0.9;
    global.dayNightColor = 16777215;
    global.dayNightColorHalf = 16777215;
    global.dayNightLightsAlpha = 0;
}
