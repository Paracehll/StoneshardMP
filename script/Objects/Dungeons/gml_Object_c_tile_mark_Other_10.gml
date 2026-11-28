if (duration != -4)
{
    duration--;
    
    if (duration <= 0)
    {
        duration = 0;
        
        if (!animation_destroy)
            instance_destroy();
        else
            is_execute = true;
    }
}

target_execute_array = [];
