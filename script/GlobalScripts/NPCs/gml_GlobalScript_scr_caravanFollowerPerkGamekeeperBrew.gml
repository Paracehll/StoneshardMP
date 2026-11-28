function scr_caravanFollowerPerkGamekeeperBrew()
{
    scr_caravanFollowerPerksSetValue("Gamekeepers_Brew", "perk_kd", 7);
    
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        scr_inventory_add_item(2849);
    
    scr_characterStatsUpdateAdd("brewAlda", 1);
}

function scr_caravanFollowerPerkGamekeeperBrewCooldownExists()
{
    return scr_caravanFollowerPerksGetValue("Gamekeepers_Brew", "perk_kd") > 0;
}
