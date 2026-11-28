if (is_lock && !scr_unitTurnGetTime() && (!scr_is_cutscene() && can_press()))
{
    var _consum = scr_instance_exists_item(5234, "data", false, UnknownEnum.Value_8, "duration");
    
    if (!_consum)
    {
        scr_door_lock_impact();
        scr_allturn();
    }
    else
    {
        open_consume = _consum;
        event_user(7);
    }
}

enum UnknownEnum
{
    Value_8 = 8
}
