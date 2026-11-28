event_inherited();

with (npc_target)
    instance_destroy();

if (is_full_destroy)
{
    var range = random_range(35, 75);
    
    with (scr_weapon_loot(choose("Militia Spear"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    scr_delete_npc("any");
}
