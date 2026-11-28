event_inherited();
var _owner = scr_glmap_getOwnerLocation();

if (scr_globaltile_get("playerInJail", _owner.x, _owner.y))
{
    if (state == "work")
    {
        state = "idle";
        scr_update_FSM_NPC();
        scr_stateMoveToPlayer();
    }
}

if (state != "move_to_player" && state != "KO" && state != "attack")
{
    var _faction = scr_globaltile_get("Fraction", _owner.x, _owner.y);
    
    if (scr_globalFraction(_faction, "Crime Status") >= 1)
    {
        state = "idle";
        scr_update_FSM_NPC();
        scr_stateMoveToPlayer();
    }
}
