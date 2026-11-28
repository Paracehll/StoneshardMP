event_inherited();
var _exist = false;

with (o_db_ini_lost)
{
    if (id != other.id)
    {
        if (target == other.target)
            _exist = true;
    }
}

if (_exist)
{
    destroy_anim = false;
    actionsLogDrop = false;
    instance_destroy();
    exit;
}

event_user(5);
