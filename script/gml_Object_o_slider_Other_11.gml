if (fixed)
{
    if (fixedSteps > 0)
    {
        var _fixedStepSize = 1 / fixedSteps;
        positionPercent = math_round(positionPercent / _fixedStepSize) * _fixedStepSize;
    }
    else
    {
        positionPercent = 0.5;
    }
}

position = scr_convertToNewRange(positionPercent, positionMin, positionMax, 0, 1);
value = scr_convertToNewRange(positionPercent, valueMin, valueMax, 0, 1);
scr_guiPositionOffsetUpdate(id, position, guiPositionOffsetTop);
