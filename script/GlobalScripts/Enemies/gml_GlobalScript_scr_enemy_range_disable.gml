function scr_enemy_range_disable()
{
    scr_enemyArcherChangeToMelee();
    is_can_switch_to_archer = false;
    is_shoot = false;
    crossbowIsLoaded = false;
    isCrossbowmanEnemy = false;
    reload = false;
    ammoCount = 0;
}
