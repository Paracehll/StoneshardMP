if (instance_exists(o_invisible_skill))
    exit;

if (!scr_is_cutscene())
{
    if (instance_exists(o_journal))
        scr_journalClose();
    else
        scr_journalOpen(0);
}
