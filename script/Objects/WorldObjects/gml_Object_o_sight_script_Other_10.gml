event_inherited();

if (!is_execute)
{
    if (scriptEvent != -4)
        scriptEvent();
    
    is_execute = true;
}

if (text2 != "N/A")
    alarm[0] = 15;
