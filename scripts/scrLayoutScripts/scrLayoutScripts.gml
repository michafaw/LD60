


function scrXYForCellPositionXY(cellXY){
	live_auto_call;
	
	var origin = global.topKeyPositionXY;
	var spacing = [global.cellSpacingXY[0]*cellXY[0], global.cellSpacingXY[1]*cellXY[1]];
	var offset = [global.cellRowOffsetXY[0]*cellXY[1], global.cellRowOffsetXY[1]*cellXY[1]];
	
	// Set as if the rows were left aligned
	var pos = Vec2Add(origin, spacing);
	
	// Add the row offset
	pos = Vec2Add(pos, offset);	
	
	return pos;
}


// Returns [-1, -1] if the position is out of bounds
function scrCellPositionXYForXY(screenXY) {
	live_auto_call;
	
	var originCenter = global.topKeyPositionXY;
	var spacing = global.cellSpacingXY;
	var offset = global.cellRowOffsetXY;
	
	var originTopLeft = Vec2Add(originCenter, [-spacing[0]*0.5, -spacing[1]*0.5]);
	var origin = originTopLeft;
	
	var cellY = floor( (screenXY[1] - origin[1]) / (spacing[1] + offset[1]) );
	var cellX = floor( (screenXY[0] - origin[0] - offset[0]*cellY ) / spacing[0] );
	
	
	
	// Quick hack to determine if we're out of bounds
	// Relies on magic numbers and assumptions about num cells in a row (num = row#)
	var numRows = 5;
	
	if (cellY < 0 || cellY >= numRows) {
		return [-1, -1];	
	}
	
	if (cellX < 0 || cellX > cellY) {
		return [-1, -1];	
	}
	
	
	return [cellX, cellY];
}


function scrCellForCellPositionXY(cellXY) {
	live_auto_call;

	/*
	// Quick hack using collision masks
	var posXY = scrXYForCellPositionXY(cellXY);
	var instance = collision_point(posXY[0], posXY[1], objTypewriterKey, false, false);
	return instance;
	*/
	
	// Look through all cells to get the one with this CellXY
	with(objTypewriterKey) {
		if (self.cellXY[0] == cellXY[0] && self.cellXY[1] == cellXY[1]) {
			return self;
		}
	}
	return noone;
}

// Create script that takes in a script pointer (name) and iterates over all cells calling it on the cell -- Micha TODO
/*
for (var j = 0; j < 5; j++) {
	for (var i = 0; i <= j; i++) {
		var pos = scrXYForCellPositionXY([i,j]);
		draw_set_color(c_gray);
		
		draw_rectangle(pos[0]-spacingX, pos[1]-spacingY, pos[0]+spacingX, pos[1]+spacingY, true);
		
		// Cell position label
		var cellPosOffset = [-spacingX+15, -spacingY+10]
		draw_rectangle(pos[0]-15 + cellPosOffset[0], pos[1]-10 + cellPosOffset[1], pos[0]+15 + cellPosOffset[0], pos[1]+10 + cellPosOffset[1], false);
		draw_set_color(c_aqua);
		draw_text(pos[0] + cellPosOffset[0], pos[1]+ cellPosOffset[1], string(i) + "," + string(j));
	}
}
*/

function createTypewriteKeyAtCellXY(cellXY) {
	live_auto_call;	
	
	var pos = scrXYForCellPositionXY(cellXY);
	var newKey = instance_create_layer(pos[0], pos[1], "TypewriterKeys", objTypewriterKey);
	newKey.cellXY = cellXY;
	
	//newKey.letter = choose("T", "W", "A", "S", "B", "R", "I", "L", "L", "I", "G");//
	newKey.letter = choose("T", "O", "B", "E", "O", "R", "N", "O", "T");
}

function scrSwapTypewriterKeyInstances(key1, key2) {
	live_auto_call;
	
	// Swap each cell's internal cellXY
	var tempXY = [key2.x, key2.y];
	var tempCellXY = key2.cellXY;
		
	// Cell locations
	key2.cellXY = key1.cellXY;
	key1.cellXY = tempCellXY;
		
	// On screen locations
	/*
	// Instant swap version
	key2.x = key1.x;
	key2.y = key1.y;
	key1.x = tempXY[0];
	key1.y = tempXY[1];
	*/
	
	var key1XY = [key1.x, key1.y];
	var key2XY = [key2.x, key2.y];
	
	key1.isMoving = true;
	key1.movePrevXY = key1XY;
	key1.moveDestXY = key2XY;

	key2.isMoving = true;
	key2.movePrevXY = key2XY;
	key2.moveDestXY = key1XY;
	
	key1.isSelected = false;
}