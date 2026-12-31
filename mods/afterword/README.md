# Afterword

Things to do after 100%. Strangers start them, and they aren't on the map until
you've met them:

- **The hunter** from `mods/buffalo-hunt` is out in the Badlands shooting at a
  buffalo, so listen for the shots. Help him and you go hunting as your own
  Colton, for $5.
- **Pat Denton** is back in front of the marshal's office in Dodge, and on the
  map from the start. He tells you about the Night Train, which carries the last
  of Magruder's gold to Empire. Start on the roof of the last car and
  fight your way to the strongbox before the train gets there. It is always
  played on Insane, with no checkpoints, and pays $25. There is whiskey on the
  second and the fourth flatcar.
- **Fights-at-Dawn** needs help once the train has been robbed. The gold was
  guarded by Captain Silas Holloway, who now leads what is left of Magruder's
  men and blames Colton White for its loss. Pat Denton tells you, and the fort
  shows up on the map. Talk to Fights-at-Dawn in its yard to start Holloway's
  Crusade: cannon from the towers against three waves of riders, then canoes and
  keelboats on the river, and in the end three waves of
  men through the gate. The captain himself gets away. Don't let the gate
  fall. Each part has a checkpoint. It is played on Insane and pays $25.
- **A wanted poster of Colton White** hangs on the bounty board in Dodge after that.
  Read it to start In Your Name, and ride after him: Seth's men are holding a rancher's family at
  Hecht Ranch and say they are Colton's. Free the daughters, keep the farmhouse
  from burning, and get the rancher's wife off the rope and home. Eight parts
  with a checkpoint each, $25. It doesn't count as a bounty.
- **Many Wounds** waits at the Apache village after that, with Fights-at-Dawn.
  They have found Captain Holloway's camp. Talk to him to start Holloway's Last
  Stand: ride against his three lines and his Gatling gun with the horsemen of
  both tribes, take the gun, go after him up the mountain and fight him there
  alone. Six parts with a checkpoint each, $25.
- **The bottle shooter** is at the water trough by the windmill at Hecht Ranch,
  drunk, and missing ten bottles. Listen for the shots here too. He bets $5 that
  he can still beat you: most bottles wins, and a tie means another round. Then
  he offers a second round for $10 more, or you can take the $5 and leave. Only
  plain bullets count, from about where he stands: explosive rounds would break
  all ten at once.
- **The mail rider** lies shot in the Northern Rockies, where a path up the
  mountain leaves the road above Piper Lake. The Kragen boys robbed him. Climb up
  to their camp and kill Joe Kragen for $20: it is Kragen's Stronghold from
  `mods/minigames`, with your own weapons. Each part has a checkpoint.
- **The rancher** waves you down by the railroad, east of the Badlands. A thief is
  riding off on his horse. Shoot the man and not the horse, then ride her back,
  for $10.
- **The gambler** sits crying outside Hoodoo's in Empire, after you have
  cleaned out the poker table there. The money was a loan shark's. Go with him to
  ask for more time, and keep him alive when the answer is no, for $20.
- **The young gun** stands in front of the Alhambra in Dodge and wants a duel.
  Three men, each faster than the one before. Stand still and draw when the bell
  rings, not before. $30.
- **The barber's brother** waits below the water tower in Dodge. The Red Hand is
  about to hang the barber for something Colton White did. Shoot the rope, then
  get him to safety, for $15.
- **The preacher** at the old house by the river below Empire rings his bell
  every evening, and raiders hear it. Protect him until dark, for $15. Look
  before you shoot at the last one.
- **Chavez** waits by the road below Empire, where the rebels had their cannon. Magruder's money is still in
  the bank. Soapy keeps the teller busy, you blow open the safe in the cellar, and
  the three of you share. Four parts with a checkpoint each, $75.
- **The federal marshal** at Empire's jail wants the moonshiners gone. Grab the one
  who sells it, drag him to the cell and make him talk. Then burn five stills with
  whiskey bombs, get out of a mine before it blows, and stop Irish. After the
  mission Moonshine in GUN Showdown. A checkpoint at every step, $75.
- **The challenge board** stands in the town square of Empire, and is on the map
  from the start. It has three minigames from `mods/minigames`, with your own
  weapons: $25 for 15 bears in five minutes, $25 for 15 Hollisters in five
  minutes, and $25 to run the Red Hand out of Dodge. Each pays once. The board
  keeps your best scores, and you are back at it when a challenge is over.
- **An outhouse** stands in the yard of Magruder's old mine; the east gate is open.
  Jasper Finch has locked himself in. He sold a dozen men the same map to gold that isn't
  there, and they are coming for him. Keep them off the door while he makes excuses
  through it. Three parts with a checkpoint each, $20.
- **One Eye Bill** will sit at the Alhambra in Dodge after the last story mission,
  with a bottle for Ned and a letter. That mission isn't made yet, so for now he
  only comes when `afterword_ned_early` in `scripts/game/mission.q` is 1.
  $10.
- **The gunsmith** stands outside his shop in Dodge, the one with the GUNSMITH
  sign. He sells two rifles and a third level of some upgrades:

  | Item | Price | |
  |---|---|---|
  | Henry 1860 | $300 | 16 shots, very fast, each as hard as Ned's Ferguson |
  | Colt revolving rifle 1855 | $400 | 6 shots, the hardest hitting gun there is |
  | Pistol / rifle speed loader 3 | $150 / $200 | 30% quicker than level 2 |
  | 3rd extra health slot | $250 | one more swig in the flask |
  | 3rd extra dynamite slot | $150 | two more sticks |
  | Cavalry horse chow | $200 | a tougher horse |

  A third level needs the second one first. The rifles have no models of their
  own: the Henry looks like the Winchester, the Colt like the Remington, or the Sharps when
  you zoom in.

The missions pay once per save. After that the mission is under AFTERWORD in the
pause menu, to play again for nothing.

Strangers show up when the story is finished and the game is 100% complete. Set
`afterword_needs_100` in `scripts/game/mission.q` to 0 to meet them any time in
free roam. What you've done is kept in spare flags of the normal save, which
still loads without the mod. You can't save during a stranger's mission.

The gunsmith's rifles are stored under the names of two rifles that the game has
but never hands out, `RIFLE_START` and `joe_kragen_rifle`. Without the mod they
turn into those. The second is also Kragen's rifle in `mods/cut-weapons`, so
with both mods installed that one is the Colt or Kragen's, whichever mod comes
last.

The mod also fixes a bug of the game: people blown apart more than 60 feet away,
as Ned's Ferguson does, were left standing with their arms out.

What is planned next, and the story behind it:
[docs/afterword-design.md](../../docs/afterword-design.md). It gives away the
ending.
