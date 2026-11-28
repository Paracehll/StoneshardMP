posgridTileIsFree = true;
var _po_id = ds_grid_get(o_controller.posgrid, x div 26, y div 26);

if (instance_exists(_po_id))
{
    if (object_is_ancestor(_po_id.object_index, o_unit))
        posgridTileIsFree = false;
}

var _ground = scr_is_ground(x, y);

if (_ground == 0)
    image_alpha = 0.4;
