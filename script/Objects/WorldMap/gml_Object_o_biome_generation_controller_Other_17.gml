scr_locationRoomPresetFlagsResetersExecute("default");

with (o_placeListBlockMarker)
{
    scr_normalizeTileObject();
    var _markerX = x div 26;
    var _markerY = y div 26;
    var _width = image_xscale;
    var _height = image_yscale;
    var _endX = _markerX + _width;
    var _endY = _markerY + _height;
    ds_grid_set_region(other.markerCollisionGrid, _markerX, _markerY, _endX, _endY, -1);
    instance_destroy();
}

scr_tileclear();
