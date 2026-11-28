var _xx = x div 26;
var _yy = y div 26;

if (scr_tile_get_instance(_xx, _yy, 0, 0) == id)
    ds_grid_set(o_controller.posgrid, _xx, _yy div 26, -4);

scr_onUnitEffectsDestroy();
