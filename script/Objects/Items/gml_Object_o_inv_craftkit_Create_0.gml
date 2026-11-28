event_inherited();
charge = 10;
max_charge = charge;
drop_gui_sound = 1137;
pickup_sound = 1138;
scr_consum_atr(1);

do_choose_sprite = function()
{
    var _stage = 0;
    var _tier = charge / max_charge;
    
    if (_tier > 0.5)
        _stage = 0;
    else if (_tier > 0.25)
        _stage = 1;
    else
        _stage = 2;
    
    i_index = _stage;
};
