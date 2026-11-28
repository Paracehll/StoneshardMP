function sprite_get_data_on_texture(arg0, arg1)
{
    var _uvs = sprite_get_uvs(arg0, arg1);
    return [sprite_get_xoffset(arg0) - _uvs[4], sprite_get_yoffset(arg0) - _uvs[5], sprite_get_width(arg0) * _uvs[6], sprite_get_height(arg0) * _uvs[7]];
}
