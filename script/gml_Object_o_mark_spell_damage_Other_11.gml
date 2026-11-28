var _owner = owner;

if (!instance_exists(owner))
    owner = id;

damage_done = scr_skill_damage(target, true, false, Bodypart_Target);
owner = _owner;

if (scr_actionsLogVisible(target))
    scr_actionsLogHealthLoss(id, target, damage_done);
