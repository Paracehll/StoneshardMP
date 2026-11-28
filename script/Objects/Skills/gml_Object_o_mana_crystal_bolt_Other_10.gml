event_user(1);

if (instance_exists(owner))
    Arcane_Damage = owner.Arcane_Damage * (is_crit ? max(1, owner.Miracle_Power / 100) : 1);
else
    Arcane_Damage = 10;

event_inherited();
