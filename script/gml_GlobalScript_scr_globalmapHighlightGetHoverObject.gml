function scr_globalmapHighlightGetHoverObject(arg0, arg1)
{
    var _hoverObject = -1;
    
    if (scr_globalmapRumorExists(arg0, arg1))
    {
        _hoverObject = 2794;
    }
    else
    {
        var _paperExists = scr_globalmapPaperExists(arg0, arg1, true);
        var _fogExists = scr_globalmapFogExists(arg0, arg1);
        var _isOpen = scr_globaltile_get("isOpen", arg0, arg1);
        
        switch (scr_globaltile_get("Type", arg0, arg1, "N/A"))
        {
            case "Settlement":
                if (_isOpen || _paperExists || !_fogExists)
                    _hoverObject = 136;
                
                break;
            
            case "PointOfInterest":
                if (scr_glmap_isHiddenPOI(arg0, arg1))
                {
                    if (_isOpen)
                        _hoverObject = 2794;
                    else
                        _hoverObject = 3675;
                }
                else
                {
                    var _subtype = scr_globaltile_get("Subtype", arg0, arg1);
                    
                    if (_subtype == "Location")
                        _hoverObject = 2794;
                    else if (_isOpen && !_fogExists)
                        _hoverObject = 2794;
                    else
                        _hoverObject = 3675;
                }
                
                break;
            
            case "Dungeon":
                var _subtype = scr_globaltile_get("Subtype", arg0, arg1);
                
                if (_subtype == "Cave")
                {
                    if (_isOpen && !_fogExists)
                        _hoverObject = 6618;
                    else
                        _hoverObject = 3675;
                }
                else if (_isOpen || _paperExists || !_fogExists)
                {
                    _hoverObject = 6618;
                }
                else
                {
                    _hoverObject = 3675;
                }
                
                break;
            
            default:
                _hoverObject = 3675;
                break;
        }
    }
    
    return _hoverObject;
}
