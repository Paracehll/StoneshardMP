if (target == -4)
    exit;

if (!instance_exists(owner))
    exit;

event_inherited();
Fire_Damage = damage;
var _dmg = scr_skill_damage(target, true, false);

if (_dmg > 0)
{
    if (scr_actionsLogVisible(target))
        scr_actionsLogHealthLoss(id, target, _dmg);
}
