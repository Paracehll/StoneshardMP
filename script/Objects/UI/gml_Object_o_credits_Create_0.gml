position = 0;
positionSpeed = 1;
minPositionSpeed = positionSpeed;
maxPositionSpeed = minPositionSpeed * 3;
backersSpaceHeight = 5;
smallSpaceHeight = 10;
bigSpaceHeight = 40;
height = 0;
creditsPartsList = __dsDebuggerListCreate();
height += scr_creditsAdd(creditsPartsList, "sprite", [12330], bigSpaceHeight);
height += scr_creditsAdd(creditsPartsList, "titleText", [scr_creditsGetTitle("codeLead"), scr_creditsGetText("codeLead")], bigSpaceHeight);
height += scr_creditsAdd(creditsPartsList, "titleText", [scr_creditsGetTitle("code"), scr_creditsGetText("code")], bigSpaceHeight);
height += scr_creditsAdd(creditsPartsList, "titleText", [scr_creditsGetTitle("artLead"), scr_creditsGetText("artLead")], smallSpaceHeight);
height += scr_creditsAdd(creditsPartsList, "titleText", [scr_creditsGetTitle("environmentArt"), scr_creditsGetText("environmentArt")], smallSpaceHeight);
height += scr_creditsAdd(creditsPartsList, "titleText", [scr_creditsGetTitle("conceptArt"), scr_creditsGetText("conceptArt")], smallSpaceHeight);
height += scr_creditsAdd(creditsPartsList, "titleText", [scr_creditsGetTitle("animationsVFX"), scr_creditsGetText("animationsVFX")], bigSpaceHeight);
height += scr_creditsAdd(creditsPartsList, "titleText", [scr_creditsGetTitle("gameDesignNarrative"), scr_creditsGetText("gameDesignNarrative")], smallSpaceHeight);
height += scr_creditsAdd(creditsPartsList, "titleText", [scr_creditsGetTitle("gameDesignBalance"), scr_creditsGetText("gameDesignBalance")], bigSpaceHeight);
height += scr_creditsAdd(creditsPartsList, "titleText", [scr_creditsGetTitle("soundDesign"), scr_creditsGetText("soundDesign")], bigSpaceHeight);
height += scr_creditsAdd(creditsPartsList, "titleText", [scr_creditsGetTitle("music"), scr_creditsGetText("music")], bigSpaceHeight);
height += scr_creditsAdd(creditsPartsList, "titleText", [scr_creditsGetTitle("voiceOver"), scr_creditsGetText("voiceOver")], bigSpaceHeight);
height += scr_creditsAdd(creditsPartsList, "titleText", [scr_creditsGetTitle("testingQA"), scr_creditsGetText("testingQA")], bigSpaceHeight);
height += scr_creditsAdd(creditsPartsList, "titleText", [scr_creditsGetTitle("localization"), scr_creditsGetText("localization")], bigSpaceHeight);
height += scr_creditsAdd(creditsPartsList, "titleText", [scr_creditsGetTitle("specialThanks"), scr_creditsGetText("specialThanks")], bigSpaceHeight);
height += scr_creditsAdd(creditsPartsList, "spriteText", [14996, scr_creditsGetText("hypeTrain")], bigSpaceHeight);
var _backersListSize = ds_list_size(global.backersTextList);
height += scr_creditsAdd(creditsPartsList, "backersTitleText", [scr_creditsGetTitle("kickstarterBackers"), ds_list_find_value(global.backersTextList, 0), ds_list_find_value(global.backersTextList, 1)], backersSpaceHeight);

for (var _i = 2; _i < _backersListSize; _i += 2)
{
    var _backersLeftText = ds_list_find_value(global.backersTextList, _i);
    var _backersRightText = ds_list_find_value(global.backersTextList, _i + 1);
    var _spaceHeight = backersSpaceHeight;
    
    if ((_i + 2) >= _backersListSize)
        _spaceHeight = bigSpaceHeight;
    
    height += scr_creditsAdd(creditsPartsList, "backersText", [_backersLeftText, _backersRightText], _spaceHeight);
}

height += scr_creditsAdd(creditsPartsList, "sprite", [7120]);
creditsPartsListSize = ds_list_size(creditsPartsList);
creditsPartsStart = 0;
