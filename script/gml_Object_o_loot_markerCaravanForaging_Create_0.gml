event_inherited();
isWeapon = false;
chance = 100;
var _biome = scr_globaltile_get("Biome");
var _forest = scr_globaltile_get("Forest");

switch (_biome)
{
    case "Middle":
        if (_forest)
            loot = choose(4213, 4204, 4424, 4423, 4425, 4422, 4430, 4431, 4433, 4245, 884);
        else
            loot = choose(4204, 4213, 4421, 4426, 4424, 4423, 4425, 4422, 4430, 4431, 4433, 4436);
        
        break;
    
    case "Pine":
        if (_forest)
            loot = choose(4210, 4215, 4424, 4423, 4425, 4438, 4252, 4241, 4245);
        else
            loot = choose(4210, 4215, 4424, 4423, 4425, 4422, 4436, 4252, 4241, 4245);
        
        break;
    
    case "Steppe":
        loot = choose(4421, 4428, 4427, 4422, 4200, 4206);
        break;
}
