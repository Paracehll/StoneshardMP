function ctr_Easing(arg0, arg1, arg2, arg3) constructor
{
    static update = function()
    {
        easingProgress = scr_approach(easingProgress, 100, easingSpeed);
        
        if (easingProgress == 100)
            isFinished = false;
    };
    
    startValue = -1;
    endValue = -1;
    easingScript = -1;
    easingSpeed = 0;
    easingProgress = 0;
    easingDelay = 0;
}
