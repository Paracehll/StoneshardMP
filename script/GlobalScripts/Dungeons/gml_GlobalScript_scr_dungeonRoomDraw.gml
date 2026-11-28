function scr_dungeonRoomDraw(arg0)
{
    var _tilesArray = arg0.TilesArray;
    var _sizeTiles = array_length(_tilesArray);
    
    for (var j = 0; j < _sizeTiles; j++)
    {
        var _tile = _tilesArray[j];
        var _sizeObjectsArray = array_length(_tile.ObjectsArray);
        
        for (var k = 0; k < _sizeObjectsArray; k++)
        {
            var _object = _tile.ObjectsArray[k];
            
            if (__is_undefined(_object))
                continue;
            
            var _globalX = (arg0.X * 26) + (_tile.X * 26) + _object.LocalX;
            var _globalY = (arg0.Y * 26) + (_tile.Y * 26) + _object.LocalY;
            var _objectName = _object.Name;
            var _scaleX = _object.ScaleX;
            var _scaleY = _object.ScaleY;
            var _objectImageIndex = _object.ImageIndex;
            var _objectParameters = _object.Parameters;
            
            if (_objectName == "o_objectDestroyer")
            {
                if (!variable_struct_exists(_tile, "Clear"))
                    continue;
            }
            
            if (__is_undefined(_objectParameters))
                _objectParameters = {};
            
            var _objIndex = __asset_get_index(_objectName);
            
            if (_objIndex == -1)
                _objIndex = 9511;
            
            with (_objectParameters)
            {
                image_xscale = !__is_undefined(_scaleX) ? _scaleX : 1;
                image_yscale = !__is_undefined(_scaleY) ? _scaleY : 1;
            }
            
            var _obj = instance_create_depth(_globalX, _globalY, 0, _objIndex, _objectParameters);
            
            with (_obj)
            {
                image_index = !__is_undefined(_objectImageIndex) ? _objectImageIndex : 0;
                image_xscale = !__is_undefined(_scaleX) ? _scaleX : 1;
                image_yscale = !__is_undefined(_scaleY) ? _scaleY : 1;
                
                if (object_is_ancestor(__asset_get_index(_objectName), c_barrierFade) || object_is_ancestor(__asset_get_index(_objectName), o_dungeon_stair_transition))
                    imageIndex = _objectImageIndex;
            }
        }
    }
}
