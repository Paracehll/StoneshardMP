event_inherited();
shine = 200;

with (target)
{
    var _isGround = scr_is_ground(xx, yy);
    
    if (_isGround == -1)
        instance_destroy(other.id);
}
