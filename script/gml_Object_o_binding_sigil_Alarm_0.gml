var _target = target;

with (scr_effect_create(6128, 13, owner, owner))
    binding_target = _target;

scr_effect_create(6128, 13, target, owner);
instance_destroy();
