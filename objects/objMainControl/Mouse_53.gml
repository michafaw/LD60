live_auto_call;

// Handle selecting a cell

var selectXY = [mouse_x, mouse_y];
var cellXY = scrCellPositionXYForXY(selectXY[0], selectXY[1]);
show_debug_message("objMainControl.LeftMpouseGlobal"); // Micha TODO
if (cellXY != [-1,-1]) {
	
	// Determine why this doesn't work yet -- Micha TODO NOW 
	// We've selected a cell within the grid
	if (selectedCell == noone) {
		// This is the first selection, assign the selected cell
		selectedCell = scrCellForCellPositionXY(cellXY);
	} else {
		
	}
	
		
}
