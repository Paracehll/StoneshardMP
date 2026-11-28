function scr_tile_gen()
{
    var xx = room_width / 2;
    var yy = room_height / 2;
    var height = room_height / 26;
    var width = room_width / 26;
    var back_layer = layer_create(argument[3]);
    var tileMap = layer_tilemap_get_id(back_layer);
    var _arrayHeight = array_height_2d(tile_array);
    var _arrayLength = array_length_2d(tile_array, 2);
    
    for (var i = 0; i < _arrayHeight; i++)
    {
        for (var j = 0; j < _arrayLength; j++)
        {
            var tile = irandom(argument[2]);
            var _mod = tile % 3;
            layer_tile_create(back_layer, i * 26, j * 26, 12369, (6 + _mod) * 26, (argument[0] + _mod) * 26, 26, 26);
        }
    }
}
