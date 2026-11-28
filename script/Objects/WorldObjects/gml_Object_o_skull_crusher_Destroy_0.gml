event_inherited();

if (!instance_exists(target) || target.HP < 1)
    scr_skill_call_passive(6631, owner);
