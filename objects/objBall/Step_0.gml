//live_auto_call;


var reachedDestination = false;

travelTimeSoFar += global.currentDelta * moveMultiplier;

if (travelTimeSoFar > travelTimeMax) {
	travelTimeSoFar = travelTimeMax;
	travelTimeSoFar = 0;
	reachedDestination = true;
}

if (reachedDestination) {
	isInitialJump = false;
	
	currCell = scrCellForCellPositionXY(destCellXY);
	letterBuffer = letterBuffer + currCell.letter;
	
	prevXY = destXY;
	
	destCellXY = scrMonkeyNextDestCellXY(destCellXY);
	destXY = scrXYForCellPositionXY(destCellXY);
	
	// Quick hack to reset letters
	if (destCellXY[0] == 0 && destCellXY[1] == 0) {
		letterBuffer = "";	
	}
}

lerpPercent = travelTimeSoFar/travelTimeMax;
positionXY = scrMonkeyJumpLerpXY(prevXY, destXY, lerpPercent);


// Handle rotation?


// Handle reaching the destination and choosing a new location -- Micha TODO


x = positionXY[0];
y = positionXY[1];

if (isInitialJump) {
	if (layer == layer_get_id("BehindTypewriter") && bbox_bottom < global.topOfTypewriter) {
		layer = layer_get_id("Instances");
	}
}
