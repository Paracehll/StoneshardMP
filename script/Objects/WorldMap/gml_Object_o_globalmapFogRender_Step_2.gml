if (paperThreshold != paperThresholdMax)
{
    paperThreshold = scr_approach(paperThreshold, paperThresholdMax, 0.025);
    surfaceRedraw = true;
}
