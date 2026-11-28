bleeding = bleedingModificator.visible;
leech = leechModificator.visible;
injury = injuryModificator.visible;

if (injury)
{
    stability = injuryModificator.stability;
    form = injuryModificator.image_index + 1;
}
else
{
    stability = true;
    form = false;
}

with (o_player)
    other.currentValue = ds_map_find_value(Body_Parts_map, other.keyMap);

if (previousValue == -4)
{
    previousValue = currentValue;
    progress = math_round(spriteProgressWidth * (currentValue / 100));
}

if (previousValue != currentValue)
{
    changeLine = previousValue < currentValue;
    previousValue = currentValue;
}
