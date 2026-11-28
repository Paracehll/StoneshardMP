function scr_loot_weaponstand02OrderPrison()
{
    if (scr_chance_value(100))
    {
        with (scr_inventory_add_weapon(choose("War Spear", "Militia Spear", "Halberd", "War Pitchfork", "Pole Flanged Mace", "Battle Sledgehammer", "Sergeant Bastard", "Yew Bow", "Soldier Bow", "Watchman Crossbow", "Belt Crossbow"), UnknownEnum.Value_1))
            scr_inv_atr_set("Duration", irandom_range(35, 60));
    }
}

enum UnknownEnum
{
    Value_1 = 1
}
