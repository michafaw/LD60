//live_auto_call;

// Handle selecting a cell

var selectXY = [mouse_x, mouse_y];
var selectCellXY = scrCellPositionXYForXY(selectXY);

debug_text = "left mouse CellXY: " + string(selectCellXY[0]) + "," + string(selectCellXY[1]);

if (selectCellXY[0] != -1 && selectCellXY[1] != -1) {
	
	var cell = scrCellForCellPositionXY(selectCellXY);
	
	// We've selected a cell within the grid
	if (selectedCell == noone) {
		// This is the first selection, assign the selected cell
		selectedCell = cell;
		// Mark the selected cell as selected so it can draw an outline around itself
		cell.isSelected = true;
	} else if (cell == selectedCell) {
		// This is the same cell, deselect it
		selectedCell = noone;
		cell.isSelected = false;
	} else {
		// Swap each cell's internal cellXY
		var tempXY = [cell.x, cell.y];
		var tempCellXY = cell.cellXY;
		
		// Cell locations
		cell.cellXY = selectedCell.cellXY;
		selectedCell.cellXY = tempCellXY;
		
		// On screen locations
		cell.x = selectedCell.x;
		cell.y = selectedCell.y;
		selectedCell.x = tempXY[0];
		selectedCell.y = tempXY[1];
		
		selectedCell.isSelected = false;
		selectedCell = noone;
	}
}
