gridX = (x div 52) - global.border_tl.x;
gridY = (y div 52) - global.border_tl.y;
tileType = "RandomEncounter";
tileSubtype = "RoadEncounter";
tileClass = "RoadCart";
canRepeat = false;
arrayName = -4;
locationName = undefined;
preset = -4;
var roadIndex = scr_glmap_findRoadTile(gridX, gridY);
var cardListMid = ["cartsAll", "cartsMid"];
var cardListSteppe = ["cartsAll", "cartSteppe"];
var biome = ds_map_find_value(ds_grid_get(global.terrainGrid, gridX, gridY), "Biome");
var cardList, cardActiveList;

switch (biome)
{
    case "Middle":
        cardActiveList = cardListMid;
        cardList = cardListMid[irandom(1)];
        break;
    
    case "Pine":
        cardActiveList = cardListMid;
        cardList = cardListMid[irandom(1)];
        break;
    
    case "Steppe":
        cardActiveList = cardListSteppe;
        cardList = cardListSteppe[irandom(1)];
        break;
    
    default:
        cardList = "cartsAll";
}

var obj = ds_unique_object_get(cardList, canRepeat);

if (__is_undefined(obj))
{
    var secondCartList = scr_glmap_getUnicArrayElement(cardActiveList, cardList);
    
    if (!__is_undefined(secondCartList))
        obj = ds_unique_object_get(secondCartList, false);
}

if (!__is_undefined(obj))
{
    var cart;
    
    switch (roadIndex)
    {
        case 0:
            cart = obj[UnknownEnum.Value_0];
            break;
        
        case 1:
            cart = obj[UnknownEnum.Value_1];
            break;
        
        case 6:
            cart = obj[UnknownEnum.Value_1];
            break;
        
        default:
            var rnd = irandom(1);
            
            if (bool(rnd))
                cart = obj[UnknownEnum.Value_0];
            else
                cart = obj[UnknownEnum.Value_1];
            
            break;
    }
    
    locationName = cart[UnknownEnum.Value_0];
    preset = cart[UnknownEnum.Value_1];
}

event_inherited();

enum UnknownEnum
{
    Value_0,
    Value_1
}
