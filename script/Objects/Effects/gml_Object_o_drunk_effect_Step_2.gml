if (instance_exists(owner))
    duration = owner.duration;
else
    instance_destroy();

strength = min(strengthMax, (duration / 25) * strengthMax);
