event_user(5);
event_inherited();
shine = 200;
can_deal_damage = true;

with (target)
{
    var _isGround = scr_is_ground(xx, yy);
    
    if (_isGround == -1)
        instance_destroy(other.id);
}
