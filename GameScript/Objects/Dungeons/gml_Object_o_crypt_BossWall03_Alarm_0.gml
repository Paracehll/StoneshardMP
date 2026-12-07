var _upWall = instance_create_depth(x, y, depth, o_crypt_BossWall03_02);
var _imageIndex = image_index;

with (_upWall)
{
    sprite_index = s_crypt_BossWall03_01_up;
    image_index = _imageIndex;
    var _roomHeight = room_height div 26;
    depth = -(_roomHeight * 26) - 11;
}
