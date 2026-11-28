depth = -y - 20;
x = -1000;
y = -1000;
var inst = instance_nearest(xstart, ystart, object_index);

if (instance_exists(inst))
{
    if (point_distance(xstart, ystart, inst.x, inst.y) < 52)
    {
        instance_destroy();
    }
    else
    {
        x = xstart;
        y = ystart;
    }
}
