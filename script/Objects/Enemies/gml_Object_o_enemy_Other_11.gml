if (isFakeMob)
{
    scr_fakeEnemyDestroy(false, false);
    exit;
}

xPreviousTurn = x div 26;
yPreviousTurn = y div 26;

if (is_string(skill))
{
    if (skill_voice_tag != "")
        scr_random_speech(skill_voice_tag, 50, id);
    
    with (o_skill_passive)
    {
        if (owner == other.id)
        {
            target = other.target;
            event_user(13);
        }
    }
    
    scr_enemy_cast_spell();
    
    if (is_player(target))
    {
        scr_stop_player();
        
        with (o_floor_target)
            alarm[2] = 2;
    }
}
else
{
    with (skill)
    {
        target = other.target;
        event_user(0);
    }
}

skill_target = -4;
is_use_skill = true;
