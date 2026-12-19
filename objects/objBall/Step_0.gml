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
	
	// Quick hack to reset letters
	if (destCellXY[0] == 0 && destCellXY[1] == 0) {
		letterBuffer = "";	
	}
	
	currCell = scrCellForCellPositionXY(destCellXY);
	if (currCell != noone) {
		letterBuffer = letterBuffer + currCell.letter;
		// Make the key bounce/trigger/etc. here -- Micha TODO
	} else {
		// Throw a warning
		// Reset the monkey?
		show_debug_message("WARNING: Monkey unable to find cell at destination when finished travelling!");
	}
	
	prevXY = destXY;
	prevCellXY = destCellXY;
	
	// Future enhancement, lock the lerp destination to the cell instance so the arc is pulled along with a swap
	destCellXY = scrMonkeyNextDestCellXY(destCellXY);
	destXY = scrXYForCellPositionXY(destCellXY);
	
	
}

lerpPercent = travelTimeSoFar/travelTimeMax;
positionXY = scrMonkeyJumpLerpXY(prevXY, destXY, lerpPercent);


x = positionXY[0];
y = positionXY[1];

if (isInitialJump) {
	if (layer == layer_get_id("BehindTypewriter") && bbox_bottom < global.topOfTypewriter) {
		layer = layer_get_id("Instances");
	}
}
