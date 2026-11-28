function ctr_SkillLine(arg0, arg1, arg2, arg3, arg4 = false) : ctr_SkillConnection(arg0) constructor
{
    static uThreshold = shader_get_uniform(shd_skillLine, "uThreshold");
    
    static knotOffsetUpdate = function(arg0, arg1)
    {
        knotOffsetX = arg0;
        knotOffsetY = arg1;
    };
    
    static update = function()
    {
        if (!active && checkConnected(pointsArray) && checkConnected(linesArray))
        {
            progressUpdate(progressStep);
            
            if (progress >= progressMax)
                active = true;
        }
    };
    
    static draw = function(arg0, arg1, arg2, arg3, arg4, arg5)
    {
        if (progress > 0)
        {
            if (drawKnot)
                scr_drawSpriteClipped(15980, 0, arg0 + offsetX + knotOffsetX, arg1 + offsetY + knotOffsetY, arg2, arg3, arg4, arg5, 1, 1, 16777215, min(1, progressNormalized / 0.5));
            
            shader_set(shd_skillLine);
            shader_set_uniform_f(uThreshold, progressEasing);
            scr_drawSpriteClipped(spriteIndex, 0, arg0 + offsetX, arg1 + offsetY, arg2, arg3, arg4, arg5, 1, 1, make_color_rgb(193, 154, 255), 1);
            shader_reset();
        }
    };
    
    static progressUpdate = function(arg0)
    {
        var _progressPrevious = progress;
        progress = clamp(progress + arg0, progressMin, progressMax);
        
        if (progress != _progressPrevious)
        {
            progressNormalized = progress / progressMax;
            
            if (progressNormalized < 0.5)
                progressEasing = 4 * progressNormalized * progressNormalized * progressNormalized;
            else
                progressEasing = 1 - (power((-2 * progressNormalized) + 2, 3) / 2);
        }
        
        return progress;
    };
    
    static progressSkip = function()
    {
        if (checkConnected(pointsArray))
        {
            active = true;
            progressUpdate(progressMax);
        }
    };
    
    with (arg0)
    {
        array_push(linesArray, other);
        linesArrayLength++;
    }
    
    spriteIndex = arg1;
    offsetX = arg2;
    offsetY = arg3;
    drawKnot = arg4;
    knotOffsetX = -1;
    knotOffsetY = -6;
    progress = 0;
    progressEasing = 0;
    progressNormalized = 0;
    progressMin = 0;
    progressMax = 100;
    progressStep = 4;
}
