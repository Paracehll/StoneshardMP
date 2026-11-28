event_inherited();
scr_selling_loot_object(1522, irandom_range(2, 3), 4935, irandom_range(3, 5), 4865, irandom_range(3, 6), 4788, irandom_range(4, 6));
scr_selling_loot_singular_stock(799);

if (scr_globaltile_reputation_perk_exists("specialtyGoods", village_xy[0], village_xy[1]))
    scr_selling_loot_singular_stock(2801);
