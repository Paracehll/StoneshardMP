with (owner)
{
    if (state != "KO" && HP > 0 && !instance_exists(o_db_crime))
        scr_dialogue_start(other.dialog_id);
}

instance_destroy();
