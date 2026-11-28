function scr_actionsLogBleeding()
{
    if (bleedingDamage)
    {
        if (scr_actionsLogVisible())
        {
            scr_damage_info(id, bleedingDamage, 0);
            scr_actionsLog("healthLossBleeding", [scr_actionsLogGetName(id), scr_colorTextStringColorTagApply(bleedingDamage, "~w~"), scr_actionsLogGetHealthType(id)]);
        }
        
        bleedingDamage = 0;
    }
}
