var k = (2.5 * owner.Vitality) / 100;

with (owner)
{
    if (HP < (max_hp * k))
        HP = max_hp * k;
}
