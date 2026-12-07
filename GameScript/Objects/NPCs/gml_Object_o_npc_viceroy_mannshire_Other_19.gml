event_inherited();
scr_selling_loot_singular_stock(4815);

if (scr_globaltile_reputation_perk_exists("specialtyGoods", village_xy[0], village_xy[1]))
    ds_list_add(selling_loot_object_persistence, 464, 1);
