event_inherited();

with (target)
{
    if (scr_instance_exists_in_list(5920) || scr_instance_exists_in_list(5918) || scr_instance_exists_in_list(5917) || scr_instance_exists_in_list(5928) || scr_instance_exists_in_list(361))
        other.duration++;
    else
        scr_random_speech("prayingProselyte", -4, id);
}
