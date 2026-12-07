event_inherited();

if (!instance_exists(owner) || owner.state != "flee")
{
    instance_destroy();
    exit;
}

with (owner)
{
    var _validate = true;
    
    if (other.is_prey_animal)
        _validate = HP != max_hp;
    
    other.visible = visible && _validate;
}
