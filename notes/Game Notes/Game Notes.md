

Immediate TODO
--------------
o Turn debug info on/off via key
o Swap keys via swiping or two clicks
o Monkey next position is based on actual cell positions and not hard coded pixel positions
o Monkeys register a key when they hit it
o Show monkey text over each monkey for now, clear on repeat

o Move cell debug to a key (or remove)
o Animate keys swapping so it's more obvious
- Show karaoke sentence as monkeys fill it out




Current Micha TODO List
-----------------------
o Create function to create a key instance for a cellXY
- (Partially done) Create a function to look through all cellXYs (and create each key instance)
o Create different letters on each key
o Keep a buffer of each monkey's word progression
- Create a visualizer for monkeys going through a sentence/word, like a karaoke bouncing ball (as a monkey)
	- Only if/when they match
	- Do non-top-starting matches count?
	- How do bigger words get created? Do letters loop around, but maybe only as they keep matching?
- Animate keys changing position
- Add a debug key (shift-backspace) to manually set the seed (to 0?) when objMainControl starts
	
- Allow player to swap keys via match-3 swiping
	o Two clicks
	- Swipe
- Allow lookup of which cell is (or should be) in each position, possibly with how close it is to being there (lerp percent if moving)
	- This could be used as a way to have monkeys fall through if there is no key there



