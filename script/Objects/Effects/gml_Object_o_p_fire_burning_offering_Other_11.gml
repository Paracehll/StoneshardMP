if (instance_exists(target) && target.typeID != "vampire" && target.typeID != "undead")
{
    event_inherited();
    duration = 0;
}
