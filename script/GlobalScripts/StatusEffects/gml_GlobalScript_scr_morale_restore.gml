function scr_morale_restore()
{
    var _value = 0;
    
    if (HP > (max_hp * 0.5))
        _value += 0.5;
    
    if (HP > (max_hp * 0.75))
        _value += 0.5;
    
    if (HP > (max_hp * 0.95))
        _value += 0.5;
    
    scr_morale_add(_value);
    scr_morale_log("+" + string(_value) + " восстановление морали", id);
}
