function scr_slotSaveTitleKeyPrepare()
{
    var _titleKey = "N/A";
    
    if (0 || global.playerGridX == -4)
    {
        _titleKey = scr_prologue_getTitleKey();
    }
    else
    {
        var _playerGridX = global.playerGridX;
        var _playerGridY = global.playerGridY;
        var _rumorKey = scr_globaltile_get("RumorKey", _playerGridX, _playerGridY, "N/A");
        
        if (_rumorKey != "N/A" && _rumorKey != "PointOfInterest")
            _titleKey = "Rumor";
        else if (_playerGridX == scr_caravanPositionGetX() && _playerGridY == scr_caravanPositionGetY())
            _titleKey = "CaravanCamp";
        else
            _titleKey = scr_glmap_getTitleKey(_playerGridX, _playerGridY);
    }
    
    ds_map_set(global.characterDataMap, "locationTitleKey", _titleKey);
}
