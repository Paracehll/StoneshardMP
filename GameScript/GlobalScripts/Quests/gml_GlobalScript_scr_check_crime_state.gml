function scr_check_crime_state()
{
    if (0 || global.playerGridX == -4)
        return -4;
    
    var _owner = scr_glmap_getOwnerLocation();
    var _fraction = scr_globaltile_get("Fraction", _owner.x, _owner.y);
    
    if (_fraction == -4 || !scr_globaltile_get("has_crime"))
    {
        with (o_db_crime)
            instance_destroy();
    }
    else if (!instance_exists(o_db_crime))
    {
        var _state = scr_globalFraction(_fraction, "Crime_State");
        
        if (_state == 1)
            scr_effect_create(2138, 1);
        else if (_state == 2)
            scr_effect_create(2462, 1);
    }
    else
    {
        var _state = scr_globalFraction(_fraction, "Crime_State");
        
        if (_state == 0)
        {
            with (o_db_crime)
                instance_destroy();
        }
    }
}
