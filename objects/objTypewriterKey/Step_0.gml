//live_auto_call;


if (isMoving) {
	// Set depth to be above all other keys, reset depth to layer+y -- Micha TODO
	
	var reachedDestination = false;

	travelTimeSoFar += global.currentDelta * moveMultiplier;

	if (travelTimeSoFar > travelTimeMax) {
		travelTimeSoFar = travelTimeMax;
		travelTimeSoFar = 0;
		reachedDestination = true;
	}

	if (reachedDestination) {
		isMoving = false;
		x = moveDestXY[0];
		y = moveDestXY[1];
		movePrevXY = [-1,-1];
		moveDestXY = [-1,-1];
	} else {
		lerpPercent = travelTimeSoFar/travelTimeMax;
		positionXY = scrTypewriterKeySwapLerpXY(movePrevXY, moveDestXY, lerpPercent);

		x = positionXY[0];
		y = positionXY[1];
	}
}


/*
isMoving = false;
movePrevXY = [-1,-1]; // screen XY
moveDestXY = [-1,-1]; // screen XY
*/