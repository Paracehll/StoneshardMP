if (!is_o_NPC_ancestor)
{
    scr_units_sprites_init();
    
    if (!is_flying && (state == "attack" || state == "npc combat" || state == "alarm"))
        scr_enemy_toggle_flight(true);
}

alarm[3] = 1;
