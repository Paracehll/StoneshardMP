function scr_characterBuffReceived(arg0)
{
    if (!(0 || global.playerGridX == -4))
    {
        var _isPlayerTarget = is_player(target);
        
        if (is_player(owner) && !_isPlayerTarget)
            scr_characterStatsUpdateAdd(arg0, 1);
        else if (_isPlayerTarget)
            scr_characterStatsUpdateAdd(arg0 + "Received", 1);
    }
}
