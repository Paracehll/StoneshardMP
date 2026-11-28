if (have_stages)
{
    if (stage < 1)
        stage = 1;
    
    duration = min(duration, max_duration);
    stage = min(stage, max_stage);
    
    if (stage != previousStage)
    {
        textTransform = 0;
        previousStage = stage;
    }
}

with (target)
    stats_is_change = true;
