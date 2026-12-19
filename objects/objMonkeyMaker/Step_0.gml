//live_auto_call;


var shouldSpawnMonkey = false;


currSpawnCooldown -= global.currentDelta;


if (currSpawnCooldown < 0) {
	currSpawnCooldown = baseSpawnCooldown;
	if (numMonkeys < monkeyPool) {
		shouldSpawnMonkey = true;
	}
}

if (shouldSpawnMonkey) {
	var monkeyInitialLayerName = "BehindTypewriter";
	
	var monkeyOffset = irandom_range(-128, 128);
	
	var newMonkey = instance_create_layer(x + monkeyOffset, y, monkeyInitialLayerName, objBall);
	newMonkey.prevXY = [newMonkey.x, newMonkey.y];
	newMonkey.destXY = global.topKeyPositionXY;
	// newMonkey.prevCellXY defaults to [-1,-1] (unknown/unset)
	newMonkey.destCellXY = [0,0];
	
	numMonkeys++;
}