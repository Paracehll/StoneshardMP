if (instance_exists(owner) && instance_exists(target))
    event_user(0);
else
    instance_destroy();
