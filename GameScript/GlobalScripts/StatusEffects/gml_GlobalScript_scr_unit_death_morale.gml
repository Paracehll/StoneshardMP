function scr_unit_death_morale()
{
    scr_bs_on_death();
    scr_unit_ally_process(false, scr_morale_ally_death);
}
