//live_auto_call;


// Pyramid shape assumes count in a row is equal to its row number
// e.g. row 2 has 2 keys (using top row as row 1)
global.numRows = 5;


for (var j = 0; j < global.numRows; j++) {
	for (var i = 0; i <= j; i++) {
		createTypewriteKeyAtCellXY([i, j]);
	}
}


