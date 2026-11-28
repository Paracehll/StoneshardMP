scr_cutscene_stop();

with (o_floor_target)
    can_move = true;

scr_unitRenderHiddenUpdate(6978, false);
scr_quest_set_progress("Escape the Dungeon", "Open Inventory", 0);
