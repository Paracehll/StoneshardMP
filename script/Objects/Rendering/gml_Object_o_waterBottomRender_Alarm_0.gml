var _layer = layer_get_id("WaterTiles");

if (_layer != -1)
{
    var _layerElementsArray = layer_get_all_elements(_layer);
    var _layerElementsArrayLength = array_length(_layerElementsArray);
    var _cellsWidth = room_width div 26;
    var _cellsHeight = room_height div 26;
    
    for (var _i = 0; _i < _layerElementsArrayLength; _i++)
    {
        var _tilemap = _layerElementsArray[_i];
        var _tilemapX = tilemap_get_x(_tilemap) div 26;
        var _tilemapY = tilemap_get_y(_tilemap) div 26;
        var _tilemapWidth = tilemap_get_width(_tilemap);
        var _tilemapHeight = tilemap_get_height(_tilemap);
        
        for (var _j = 0; _j < _tilemapWidth; _j++)
        {
            for (var _k = 0; _k < _tilemapHeight; _k++)
            {
                var _tileData = tilemap_get(_tilemap, _j, _k);
                var _tileIndex = tile_get_index(_tileData);
                
                if (_tileIndex != 0)
                {
                    if (_tileIndex == 16 && scr_chance_value(50))
                        _tileData = tile_set_index(_tileData, _tileIndex + irandom_range(1, 4));
                    
                    tilemap_set(waterTilemap, _tileData, _tilemapX + _j, _tilemapY + _k);
                }
            }
        }
    }
    
    layer_set_visible(_layer, false);
}
