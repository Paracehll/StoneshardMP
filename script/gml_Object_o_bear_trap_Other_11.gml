Piercing_Damage = dmg;
Armor_Piercing = 50;
Bodypart_Damage = 150;
event_inherited();

if (instance_exists(target))
{
    if (target.HP <= 0)
        achivmentCounter(5, "Trapmaker's_Art");
}
