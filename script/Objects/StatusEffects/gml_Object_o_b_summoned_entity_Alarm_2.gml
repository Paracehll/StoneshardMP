event_inherited();

with (target)
{
    owner = other.owner;
    Knockback_Immunity = true;
    is_neutral = is_player(owner);
}
