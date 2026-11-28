event_inherited();
chanceToDestroy = 99;

if (instance_exists(o_cavern_stairs_up))
{
    var _entranceID = instance_nearest(x, y, o_cavern_stairs_up);
    
    if (point_distance(x, y, _entranceID.x, _entranceID.y) <= 130)
        chanceToDestroy = 100;
}
