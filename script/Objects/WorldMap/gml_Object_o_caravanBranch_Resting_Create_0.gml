event_inherited();
branchKey = "Resting";
var _raceKey = scr_atr("raceKey");
var _shrineKey = "N/A";
var _shrineItemsArray = [];

switch (_raceKey)
{
    case "Human":
        _shrineKey = "ShrineHuman";
        _shrineItemsArray = [8632, 1, 3661, 1, 2124, 1];
        break;
    
    case "Dwarf":
        _shrineKey = "ShrineDwarf";
        _shrineItemsArray = [1657, 1, 5241, 1, 5257, 1];
        break;
    
    case "Elf":
        _shrineKey = "ShrineElf";
        _shrineItemsArray = [8764, 1, 5180, 1];
        break;
}

var _tent1 = scr_caravanUpgradeCreate(id, "Tent1", [], 88, 38);
var _shrine = scr_caravanUpgradeCreate(id, _shrineKey, _shrineItemsArray, 10, 125);
var _tent2 = scr_caravanUpgradeCreate(id, "Tent2", [7181, 1, 5268, 1, 5083, 1, 5253, 2], 88, 125);
var _dummy = scr_caravanUpgradeCreate(id, "Dummy", [6952, 1, 5253, 2], 166, 125);
var _incense = scr_caravanUpgradeCreate(id, "Incense", [1601, 1, 393, 1, 5180, 2], 10, 212);
var _tent3 = scr_caravanUpgradeCreate(id, "Tent3", [2145, 1, 5268, 1, 5083, 1, 5253, 3], 88, 212);
var _herbs = scr_caravanUpgradeCreate(id, "Herbs", [1246, 1, 5156, 2, 5163, 2, 5175, 2], 166, 212);
var _tent1Point = new ctr_SkillPoint(connectionsRender, _tent1, 88, 38);
var _shrinePoint = new ctr_SkillPoint(connectionsRender, _shrine, 10, 125);
var _tent2Point = new ctr_SkillPoint(connectionsRender, _tent2, 88, 125);
var _dummyPoint = new ctr_SkillPoint(connectionsRender, _dummy, 166, 125);
var _incensePoint = new ctr_SkillPoint(connectionsRender, _incense, 10, 212);
var _tent3Point = new ctr_SkillPoint(connectionsRender, _tent3, 88, 212);
var _herbsPoint = new ctr_SkillPoint(connectionsRender, _herbs, 166, 212);
var _line1 = new ctr_SkillLine(connectionsRender, 1254, 106, 78);
var _line2 = new ctr_SkillLine(connectionsRender, 6925, 106, 78);
var _line3 = new ctr_SkillLine(connectionsRender, 1838, 28, 165);
var _line4 = new ctr_SkillLine(connectionsRender, 7819, 106, 165);
var _line5 = new ctr_SkillLine(connectionsRender, 1254, 106, 165);
var _line6 = new ctr_SkillLine(connectionsRender, 6925, 106, 165);
var _line7 = new ctr_SkillLine(connectionsRender, 11759, 28, 191, true);
_tent2Point.addConnectedPoints([_tent1Point]);
_tent2Point.addConnectedLines([_line1]);
_dummyPoint.addConnectedPoints([_tent1Point]);
_dummyPoint.addConnectedLines([_line2]);
_incensePoint.addConnectedPoints([_shrinePoint, _tent2Point]);
_incensePoint.addConnectedLines([_line7]);
_tent3Point.addConnectedPoints([_tent2Point]);
_tent3Point.addConnectedLines([_line5]);
_herbsPoint.addConnectedPoints([_tent2Point]);
_herbsPoint.addConnectedLines([_line6]);
_line1.addConnectedPoints([_tent1Point]);
_line2.addConnectedPoints([_tent1Point]);
_line3.addConnectedPoints([_shrinePoint]);
_line4.addConnectedPoints([_tent2Point]);
_line5.addConnectedPoints([_tent2Point]);
_line6.addConnectedPoints([_tent2Point]);
_line7.addConnectedPoints([_shrinePoint, _tent2Point]);
_line7.addConnectedLines([_line3, _line4]);
