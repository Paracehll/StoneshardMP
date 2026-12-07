var _x1 = bbox_left;
var _y1 = bbox_top;
var _x2 = bbox_right;
var _y2 = bbox_bottom;

with (o_controller)
{
    astar_clear_rectangle(newgrid, _x1, _y1, _x2, _y2);
    astar_clear_rectangle(cleangrid, _x1, _y1, _x2, _y2);
}
