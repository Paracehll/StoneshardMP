function scr_intoxication_decrese()
{
    with (o_player)
    {
        var _immunity_change = Immunity_Change;
        var _current_intoxication = scr_atr("Intoxication");
        var _full_intoxication = _current_intoxication + Toxicity_Change;
        
        if (_full_intoxication > 0)
        {
            var _change_value = 0.002 * Immunity * Immunity_Influence;
            
            if (instance_exists(o_pass_skill_adaptability) && o_pass_skill_adaptability.is_open)
                _change_value *= 1.5;
            
            _change_value = min(_change_value, _full_intoxication);
            _immunity_change -= _change_value;
            Toxicity_Change -= _change_value;
        }
        
        if (Immunity > 100)
            _immunity_change -= 0.001;
        
        scr_immunity_change(_immunity_change);
        scr_intoxication_change(Toxicity_Change);
        Toxicity_Change = 0;
    }
}
