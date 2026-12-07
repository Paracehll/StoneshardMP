event_inherited();
image_speed = 0;
particles = array_create(0);
scr_particle_init(80, random_range(8, 15), 3781);
var dungeonType = scr_dungeonTypeNormalize(o_dungeon_controller.settings.DungeonType);

switch (dungeonType)
{
    case "Crypt":
        image_index = 0;
        break;
    
    case "Bastion":
    case "Catacombs":
    case "Church":
        image_index = 1;
        break;
}
