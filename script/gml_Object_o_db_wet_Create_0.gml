event_inherited();
scr_buff_atr();
chance = 25;
stack = 1;
have_stages = true;
stage = 1;
previousStage = stage;
max_stage = 4;
duration = min(duration, 361);

changeDuration = function(arg0, arg1 = false)
{
    var _isCloak = false;
    
    if (arg1 && is_player(target))
    {
        with (o_inv_back)
        {
            with (children)
            {
                if (type == "Back")
                    _isCloak = true;
            }
        }
    }
    
    if (!_isCloak || (duration + arg0) < 90)
        duration += arg0;
    
    event_user(5);
};

effect_id = -4;
