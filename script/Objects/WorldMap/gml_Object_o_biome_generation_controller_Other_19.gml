if (scr_globaltile_get("Decoration") != "N/A" && scr_globaltile_get("Decoration") != -4)
{
    var _presetName = scr_globaltile_get("Decoration");
    var _presetSize = scr_preset_get_size(_presetName, global.presets_map_encounter);
    var _width = ceil(_presetSize[0] / 26);
    var _height = ceil(_presetSize[1] / 26);
    var _BorderLT = new Vector2(1, 1);
    var _BorderRB = new Vector2(89, 89);
    var _mount = scr_globaltile_get("MountDirection");
    
    if (string_pos("North", _mount))
        _BorderLT.y = 15;
    
    if (string_pos("South", _mount))
        _BorderRB.y = 75;
    
    if (string_pos("West", _mount))
        _BorderLT.x = 15;
    
    if (string_pos("East", _mount))
        _BorderRB.x = 75;
    
    var _ZoneLT = new Vector2(26, 26);
    var _ZoneRB = new Vector2(64, 64);
    var _maxWidth = min(_ZoneLT.x - _BorderLT.x, _BorderRB.x - _ZoneRB.x);
    var _maxHeight = min(_ZoneLT.y - _BorderLT.y, _BorderRB.y - _ZoneRB.y);
    
    if (_maxWidth > _width || _maxHeight > _height)
    {
        var _x;
        
        if (_height < _maxHeight)
        {
            _x = irandom_range(_BorderLT.x, _BorderRB.x - _width);
        }
        else
        {
            var _rangeArray = [];
            var _arrayInd = 0;
            var _rangeLeft = new Range(_BorderLT.x, _ZoneLT.x);
            
            if ((_rangeLeft.Max - _rangeLeft.Min) > _width)
            {
                _rangeArray[_arrayInd] = _rangeLeft;
                _arrayInd++;
            }
            
            var _rangeRight = new Range(_ZoneRB.x, _BorderRB.x);
            
            if ((_rangeRight.Max - _rangeRight.Min) > _width)
            {
                _rangeArray[_arrayInd] = _rangeRight;
                _arrayInd++;
            }
            
            _arrayInd = irandom_range(0, _arrayInd - 1);
            var _selectedRange = _rangeArray[_arrayInd];
            _x = irandom_range(_selectedRange.Min, _selectedRange.Max - _width);
        }
        
        var _y;
        
        if ((_x + _width) > _ZoneLT.x && _x < _ZoneRB.x)
        {
            var _rangeArray = [];
            var _arrayInd = 0;
            var _rangeTop = new Range(_BorderLT.y, _ZoneLT.y);
            
            if ((_rangeTop.Max - _rangeTop.Min) > _height)
            {
                _rangeArray[_arrayInd] = _rangeTop;
                _arrayInd++;
            }
            
            var _rangeBot = new Range(_ZoneRB.y, _BorderRB.y);
            
            if ((_rangeBot.Max - _rangeBot.Min) > _height)
            {
                _rangeArray[_arrayInd] = _rangeBot;
                _arrayInd++;
            }
            
            _arrayInd = irandom_range(0, _arrayInd - 1);
            var _selectedRange = _rangeArray[_arrayInd];
            _y = irandom_range(_selectedRange.Min, _selectedRange.Max - _height);
        }
        else
        {
            _y = irandom_range(_BorderLT.y, _BorderRB.y - _height);
        }
        
        scr_preset_create(_x * 26, _y * 26, _presetName, global.presets_map_encounter);
    }
}
