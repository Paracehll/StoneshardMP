event_inherited();

if (!instance_exists(owner) || owner.state != "threat")
    instance_destroy();
