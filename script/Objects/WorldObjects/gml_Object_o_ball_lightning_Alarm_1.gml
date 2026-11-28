event_inherited();

if (instance_exists(owner))
    Shock_Damage = math_round(4 * ((100 + owner.Electromantic_Power) / 100));
