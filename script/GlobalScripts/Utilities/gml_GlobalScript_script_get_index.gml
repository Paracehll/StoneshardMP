function script_get_index(arg0, arg1 = -1)
{
    arg0 = string(arg0);
    var _scriptIndex = __asset_get_index(arg0);
    return (_scriptIndex == -1) ? arg1 : _scriptIndex;
}
