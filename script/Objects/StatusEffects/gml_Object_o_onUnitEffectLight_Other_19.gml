var _ownerIsGround = ownerIsGround;
var _ownerIsGroundMax = ownerIsGroundMax;

with (light)
{
    if (is_light_to_remove_from_array)
    {
        visible = _ownerIsGround < _ownerIsGroundMax;
        break;
    }
    
    if (_ownerIsGround < _ownerIsGroundMax)
    {
        visible = false;
        
        if (light_is_active)
        {
            light_is_active = false;
            global.__light_actualize = true;
        }
    }
    else
    {
        visible = is_light_can_viewed;
        
        if (!light_is_active)
        {
            light_is_active = true;
            global.__light_actualize = true;
        }
    }
}
