event_inherited();
scr_states_atr("o_state_heroism");
turns = 0;
save_counter = 0;
actionsLogType = "heroism";
actionsLogDrop = false;
buff_snd = 1246;
is_positive_state = true;
stage = 1;
max_stage = 5;
have_stages = true;
triggerMacro = "TrigHighHP";
stateMacro = "Heroism";
stateMoraleSanity = "HighMoraleHighSanity";
heroism_text_mp = 4;
heroism_text_he = 10;

heroismStageUpdate = function()
{
    var _count = 0;
    
    with (o_enemy)
    {
        if (visible)
        {
            if (scr_isMobAgred(id))
                _count++;
        }
    }
    
    stage = _count;
    event_user(5);
};

heroismTextRefresh = function()
{
    var _effect = scr_states_calc_psy_effect_multiplier(id);
    heroism_text_he = 10 * _effect;
    
    with (target)
        other.heroism_text_mp = 0.04 * max_mp * _effect;
};
