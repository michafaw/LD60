//live_auto_call;



if (global.show_debug_cell_info) {
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_color(c_aqua);

	var spacing = global.cellSpacingXY;
	spacingX = spacing[0]*0.5;
	spacingY = spacing[1]*0.5;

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
}


// Debug print of mouse position
if (global.show_debug_mouse_info) {
	var mouseXY = [mouse_x, mouse_y];
	
	var baseX = 100;
	var baseY = 15;

	draw_set_halign(fa_left);
	draw_set_valign(fa_middle);
	draw_set_color(c_white);
	draw_text(baseX, baseY, "Mouse: (" + string(mouseXY[0]) + "," + string(mouseXY[1]) + ")");

	var cellXY = scrCellPositionXYForXY(mouseXY);
	var cellString = "";
	if (cellXY[0] < 0) {
		cellString = "Cell: Out of Bounds";	
	} else {
		cellString = "Cell: (" + string(cellXY[0]) + "," + string(cellXY[1]) + ")"
	}
	draw_text(baseX, baseY+20, cellString);
	
	var selectedCellString = "Selected Cell: ";
	if (selectedCell == noone) {
		selectedCellString += "none";
	} else {
		selectedCellString += string(selectedCell.id);	
	}
	draw_text(baseX, baseY+40, selectedCellString);
	
	// Monkey Count
	draw_text(baseX, baseY+60, "Monkeys: " + string(objMonkeyMaker.numMonkeys));
	
	// Simulation Speed
	draw_text(baseX, baseY+80, "Speed: " + string(global.currentDelta));
}


// Debug print of debug_text
if (global.show_debug_debug_text) {
	var baseX = 700;
	var baseY = 15;

	draw_set_halign(fa_right);
	draw_set_valign(fa_top);
	draw_set_color(c_white);
	draw_text(baseX, baseY, "Debug:\n" + debug_text);
}

