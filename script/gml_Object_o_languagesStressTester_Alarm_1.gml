if (global.slotLoaded)
{
    scr_smoothRoomChange(-4, [14, 3]);
}
else
{
    if (langIndex == -2)
    {
        text += "\n  Stress-test started!";
        langIndex = 0;
    }
    else
    {
        text += ("\n    " + string(langArray[langIndex + 1]) + " passed stress-test!");
        langIndex += 2;
    }
    
    if (langIndex == langArrayLength)
    {
        langIndex = -2;
        text += "\n  Stress-test finished!";
    }
    else
    {
        global.language = langArray[langIndex];
        scr_fontsUpdate();
        
        with (instance_create_depth(-50, -50, 0, o_textLoader))
            event_user(1);
        
        scr_smoothRoomChange(-4, [2]);
    }
}
