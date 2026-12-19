//live_auto_call;

letter = "A";

cellXY = [0,0];


// Letter drawing position
letterOffsetXY = [0, -2]

// Swapping & selection
isSelected = false;
isMoving = false;
movePrevXY = [-1,-1]; // screen XY
moveDestXY = [-1,-1]; // screen XY

moveMultiplier = 1.0;
travelTimeMax= 0.6*fps;
travelTimeSoFar = 0.0;