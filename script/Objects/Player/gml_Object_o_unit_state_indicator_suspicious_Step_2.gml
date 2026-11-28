event_inherited();

if (!instance_exists(owner) || (owner.state != "alarm" && owner.state != "search"))
    instance_destroy();
