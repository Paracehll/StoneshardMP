event_inherited();
var _linesHeight = 0;
var _fluctuationsAttributesDataList = fluctuationsAttributesDataList;
var _sellingAttributesDataList = sellingAttributesDataList;
var _buyingAttributesDataList = buyingAttributesDataList;
__dsDebuggerListClear(_fluctuationsAttributesDataList);
__dsDebuggerListClear(_sellingAttributesDataList);
__dsDebuggerListClear(_buyingAttributesDataList);

with (owner)
{
    scr_hoversTradeAttributeAdd(id, "SP", "Fluctuation", _fluctuationsAttributesDataList, 0);
    scr_hoversTradeAttributeAdd(id, "BP", "Fluctuation", _fluctuationsAttributesDataList, 0);
    scr_hoversTradeAttributeAdd(id, "Trade", "Favorability", _fluctuationsAttributesDataList, 0);
    scr_hoversTradeAttributeAdd(id, "SP_Mod", "SP_Mod_Base", _sellingAttributesDataList);
    scr_hoversTradeAttributeAdd(id, "Armor", "SP_Mod", _sellingAttributesDataList, 0);
    scr_hoversTradeAttributeAdd(id, "Weapon", "SP_Mod", _sellingAttributesDataList, 0);
    scr_hoversTradeAttributeAdd(id, "Food", "SP_Mod", _sellingAttributesDataList, 0);
    scr_hoversTradeAttributeAdd(id, "Medicine", "SP_Mod", _sellingAttributesDataList, 0);
    scr_hoversTradeAttributeAdd(id, "Valuable", "SP_Mod", _sellingAttributesDataList, 0);
    scr_hoversTradeAttributeAdd(id, "Jewelry", "SP_Mod", _sellingAttributesDataList, 0);
    scr_hoversTradeAttributeAdd(id, "Alcohol", "SP_Mod", _sellingAttributesDataList, 0);
    scr_hoversTradeAttributeAdd(id, "Tool", "SP_Mod", _sellingAttributesDataList, 0);
    scr_hoversTradeAttributeAdd(id, "BP_Mod", "BP_Mod_Base", _buyingAttributesDataList, 0);
    scr_hoversTradeAttributeAdd(id, "Armor", "BP", _buyingAttributesDataList, undefined, "armor");
    scr_hoversTradeAttributeAdd(id, "Weapon", "BP", _buyingAttributesDataList, undefined, "weapon");
    scr_hoversTradeAttributeAdd(id, "Food", "BP", _buyingAttributesDataList, undefined, "food");
    scr_hoversTradeAttributeAdd(id, "Medicine", "BP", _buyingAttributesDataList, undefined, "medicine");
    scr_hoversTradeAttributeAdd(id, "Valuable", "BP", _buyingAttributesDataList, undefined, "valuable");
    scr_hoversTradeAttributeAdd(id, "Jewelry", "BP", _buyingAttributesDataList, undefined, "jewelry");
    scr_hoversTradeAttributeAdd(id, "Tool", "BP", _buyingAttributesDataList, undefined, "tool");
    scr_hoversTradeAttributeAdd(id, "Commodity", "BP", _buyingAttributesDataList, undefined, "commodity");
    scr_hoversTradeAttributeAdd(id, "Herb", "BP", _buyingAttributesDataList, undefined, "ingredient");
    scr_hoversTradeAttributeAdd(id, "Ingredient", "BP", _buyingAttributesDataList, undefined, "ingredient");
    scr_hoversTradeAttributeAdd(id, "Drug", "BP", _buyingAttributesDataList, undefined, "drug");
    scr_hoversTradeAttributeAdd(id, "Treasure", "BP", _buyingAttributesDataList, undefined, "treasure");
    scr_hoversTradeAttributeAdd(id, "Treatise", "BP", _buyingAttributesDataList, undefined, "treatise");
    scr_hoversTradeAttributeAdd(id, "Material", "BP", _buyingAttributesDataList, undefined, "material");
    scr_hoversTradeAttributeAdd(id, "Ammo", "BP", _buyingAttributesDataList, undefined, "ammo");
    scr_hoversTradeAttributeAdd(id, "Wheat", "BP", _buyingAttributesDataList, 0);
    scr_hoversTradeAttributeAdd(id, "Coal", "BP", _buyingAttributesDataList, 0);
    scr_hoversTradeAttributeAdd(id, "Salt", "BP", _buyingAttributesDataList, 0);
    scr_hoversTradeAttributeAdd(id, "Timber", "BP", _buyingAttributesDataList, 0);
    scr_hoversTradeAttributeAdd(id, "Ale", "BP", _buyingAttributesDataList, 0);
    scr_hoversTradeAttributeAdd(id, "Wine", "BP", _buyingAttributesDataList, 0);
    scr_hoversTradeAttributeAdd(id, "Cider", "BP", _buyingAttributesDataList, 0);
    scr_hoversTradeAttributeAdd(id, "Metal", "BP_Mod", _buyingAttributesDataList, 0);
    scr_hoversTradeAttributeAdd(id, "Leather", "BP_Mod", _buyingAttributesDataList, 0);
    scr_hoversTradeAttributeAdd(id, "Cloth", "BP_Mod", _buyingAttributesDataList, 0);
    scr_hoversTradeAttributeAdd(id, "Wood", "BP_Mod", _buyingAttributesDataList, 0);
    scr_hoversTradeAttributeAdd(id, "Gold", "BP_Mod", _buyingAttributesDataList, 0);
    scr_hoversTradeAttributeAdd(id, "Silver", "BP_Mod", _buyingAttributesDataList, 0);
    scr_hoversTradeAttributeAdd(id, "Gem", "BP_Mod", _buyingAttributesDataList, 0);
}

fluctuationsAttributesHeight = ds_list_size(fluctuationsAttributesDataList) * fontDmgHeight;

if (fluctuationsAttributesHeight == 0)
{
    fluctuationsTitleHeight = 0;
}
else
{
    fluctuationsTitleHeight = scr_stringGetHeight(fluctuationsTitle, global.f_dmg, textScale);
    _linesHeight += lineHeight;
}

sellingAttributesHeight = ds_list_size(sellingAttributesDataList) * fontDmgHeight;

if (sellingAttributesHeight == 0)
{
    sellingTitleHeight = 0;
}
else
{
    sellingTitleHeight = scr_stringGetHeight(sellingTitle, global.f_dmg, textScale);
    
    if (fluctuationsAttributesHeight)
        fluctuationsAttributesHeight += spaceHeight;
    
    _linesHeight += lineHeight;
}

buyingAttributesHeight = ds_list_size(buyingAttributesDataList) * fontDmgHeight;

if (buyingAttributesHeight == 0)
{
    buyingTitleHeight = 0;
}
else
{
    buyingTitleHeight = scr_stringGetHeight(buyingTitle, global.f_dmg, textScale);
    
    if (sellingAttributesHeight)
        sellingAttributesHeight += spaceHeight;
    else if (fluctuationsAttributesHeight)
        fluctuationsAttributesHeight += spaceHeight;
    
    _linesHeight += lineHeight;
}

contentWidth = minWidth;
contentHeight = fluctuationsTitleHeight + fluctuationsAttributesHeight + sellingTitleHeight + sellingAttributesHeight + buyingTitleHeight + buyingAttributesHeight + _linesHeight;
