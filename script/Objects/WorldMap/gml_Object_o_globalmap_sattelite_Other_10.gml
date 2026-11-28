scr_globaltile_set("has_crime", true, gridX, gridY);
scr_globaltile_set("NPCPanicState", "cheel", gridX, gridY);
scr_globaltile_set("rentRoomDays", 0, gridX, gridY);
scr_globaltile_set("rentRoomTimestamp", 0, gridX, gridY);
var npc_data = __dsDebuggerMapCreate();
scr_globaltile_set_map("npc_data", npc_data, gridX, gridY);
event_inherited();
