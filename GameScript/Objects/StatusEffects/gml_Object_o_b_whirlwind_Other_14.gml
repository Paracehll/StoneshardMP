with (attacker_target)
{
    if (!scr_instance_exists_in_list(6176))
        other.stage += ((HP <= 0) ? 2 : 1);
    else
        other.stage--;
}
