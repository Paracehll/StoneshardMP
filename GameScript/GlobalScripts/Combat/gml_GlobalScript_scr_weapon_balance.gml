function scr_weapon_balance(arg0, arg1)
{
    var _item = arg0;
    var _attr = arg1;
    var _k = 0.8;
    
    with (_item)
    {
        if (_attr == "Range")
        {
            if (Balance == 0)
                _k = 0.2;
            else if (Balance == 1)
                _k = 0.4;
            else if (Balance == 2)
                _k = 0.6;
            else if (Balance == 3)
                _k = 0.8;
            else if (Balance == 3)
                _k = 1;
        }
        else if (_attr == "DMG")
        {
            if (Balance == 0)
                _k = 0.25;
            else if (Balance == 1)
                _k = 0.4;
            else if (Balance == 2)
                _k = 0.6;
            else if (Balance == 4)
                _k = 1.1;
        }
        else if (Balance == 0)
        {
            _k = 0.5;
        }
        else if (Balance == 1)
        {
            _k = 0.6;
        }
        else if (Balance == 2)
        {
            _k = 0.8;
        }
        else if (Balance == 3)
        {
            _k = 1;
        }
        else if (Balance == 4)
        {
            _k = 1.2;
        }
    }
    
    return _k;
}
