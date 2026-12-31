# Afterword: design

New missions and things to do in GUN after 100%. This is the plan and the story
behind `mods/afterword`; what is already in the mod is described in
[its README](../mods/afterword/README.md).

**It gives away the whole story, including the ending.**

"Built" means it is in the mod. "Checked" means tried in the game or found in
its files. "Idea" means nobody has tried it yet.

## 1. Groundwork: one mod, `mods/afterword`
- Unlock on the game's own 100% flag. A setting in the mod turns the lock off.
- Story missions start by talking to someone in the world, like the main game. The pause menu entry, AFTERWORD, lists finished missions to replay.
- **Checked, works:** missions start from free roam with your own Colton, outfit and cash, and return there afterwards. This is the route the game's own side missions use.
- **Checked, works:** progress goes into numbered on/off flags that every save already has and the game doesn't use. It survives saving and restarting, and the save still loads with all mods removed. A new save field was no good: old saves crashed.
- Medals and paid rewards fit in the flags. A best score takes about eight of the roughly 130 free ones.
- No saving in the middle of a bonus mission.

### Brutal difficulty
- Every bonus mission is built for a fully upgraded Colton. No easy version.
- **Damage and aim:** the game's own Insane numbers are the starting point for everyone, whatever difficulty the save uses: Colton takes five times the damage he does on Normal, enemies aim far better, and there is less healing from the flask.
- **Not just tougher enemies:** more of them, from several sides, with snipers, dynamite throwers and riders. Bosses get new attacks, not only more health.
- **Less help:** few whiskey and ammo pickups. No checkpoints, except one before the final duel with Seth.
- **Brutal, not cheap:** no enemies appearing behind you, no shots from out of sight, and quick retries. I can test that a mission works, but only you can tell if it is beatable and fun, so each one gets tuned after you play it.
- **Checked, works:** a mission can switch to Insane, and your own setting comes back after finishing or giving up. Retry stays on Insane.

## 2. Poker whenever you like, in its own mod: `mods/poker` (built)
- Works from the start of free roam, not only after 100%. The same dealers in Dodge and Empire.
- **Today:** entry is free, you get 100 chips and can't lose money. Six tournaments pay $10 to $60, then it's only for fun.
- **New:** pay a buy-in (say $10 in Dodge, $25 in Empire). When you get up, your chips turn back into cash. Go broke and the money is gone. After 100%, a $100 high-stakes table opens in Empire.
- No tournaments, no mission screens, and no play without the cash.
- Poker counts toward 100% today, so I'd take it off that list. Otherwise new saves could never finish.
- To check: the card game runs inside the exe, so its 100 starting chips may be fixed. If so, only a chip's worth changes. Taking the cash itself is easy: the stores already do it.

## 3. Story: "The Other Colton White"

### Who Seth is
- **Seth Campbell,** Colton's older brother. When he was small, a river took him. His family never found him, and put up a cross with his name on it.
- **He lived.** Where he was all those years is never told.
- **The name:** Colton White becomes famous as the man who beat Magruder. Seth has the same face, only older, and people start taking him for his brother. One day he stops correcting them.
- **Why he uses it** is never stated. There are hints for three reasons, and all of them fit:
  - **Use:** the name and the face open doors, and guards look away.
  - **Envy:** both brothers were lost, but only one was found.
  - **Spite:** if he can't have that life, he can ruin it.
- **Who knew:** Many Wounds. He knew the healer's family, and that the river took their first son. He never knew that the boy was alive.
- **Colton's own name** is never explained. Nobody says what his parents called him, so the player can assume that Ned gave him both names.
- **How he knew about the gold:** he bribed one of the guards, the one Colton meets at the end of Night Train. Seth used the name Colton White with him too. He never worked for Holloway, and Holloway has never heard of him.
- **What the gold is for:** men and horses. That is how a drifter has a gang by the time of In Your Name, and why someone is buying horses in Horse Thief.

### Why Colton goes after him
- The name alone isn't enough, so it's what Seth does with it: every crime is signed "Colton White".
- It gets worse each time: a robbery, then the attack on the fort that follows from it, then a settlement full of innocent people.
- Colton sets out to stop him, not to kill him. Because Seth is his brother, he gives him one chance to walk away. Seth draws first.

### How one thing leads to the next
1. Seth, who passes for Colton White by now, buys a guard and empties the strongbox before the train leaves Dodge.
2. Colton stops the train and finds nothing. The guard blames him: "He had your face." He keeps quiet about the bribe.
3. The same guard tells Holloway that Colton White took the gold. Holloway attacks the fort.
4. The attack fails and Colton is still a hero. So Seth goes after the name itself: the poster, and Hecht Ranch.
5. The guard, now one of Seth's men, lies wounded at the ranch. Colton learns two things: the other man's name, and where he hides.
6. He can't go there yet. The canyon can't be taken without a heavy gun, and the Apaches won't leave their village while Holloway is still out there. So Holloway comes first, and his Gatling gun with him.
7. At the grave Colton learns that Seth is his brother. Now he goes to talk, not only to fight.

### What stays unsaid
- One accident, the river, and nothing else to explain: no secrets, no letters, no second coincidence.
- The player already knows the name Seth from In Your Name. The cross at the grave says **SETH CAMPBELL**, and that is the whole reveal.
- Nobody sums it up afterwards, and Seth never explains himself.

### The hint about the real game
- **Checked:** the hero's name was Seth early in development. The files still have his old look, and the hero as a child is called `BabySeth`. That child's model itself isn't in the game's archives.
- So Seth really was here first, and was dropped. One line is true in both senses: "They buried me before I ever got started."
- That one is enough. Someone who doesn't know the history should only hear a bitter brother.

### Missions
1. **Night Train.** The railroad is finished, and Magruder's last gold leaves on it at night. Colton finds the safe empty, and the last guard swears Colton White already robbed it. **Built:** Pat Denton sends you, and it pays $25.
   - It closes earlier that night: the train leaves Dodge, and Seth stands beside the track and watches it go.
   - Only the last guard knew that the box was empty, since he was paid to look away. The others fought for it because nobody had told them.
2. **Holloway's Crusade.** Captain Holloway was in charge of that gold. Hollister was his friend. He is impulsive, greedy, zealous and sadistic, swears a lot (but doesn't dwell on gore), and hates Indians, whom he calls savages. He sees the gold as his own since Magruder died, and is sure that Colton stole it. Defend the fort with Fights-at-Dawn. **Built.**
   - Holloway never fights here. At the gate he calls Colton a thief, sends his men in and rides away unhurt. To him the gold was his own once Magruder was dead.
   - It opens with him giving orders on the river bank by the wrecked steamboat: his riders gallop off and a canoe rows out.
   - Then the gate is blown in, and his men come in three waves: riders, men on foot with dynamite, and his best men, who take the most to bring down.
   - He gets away, still sure that Colton robbed his train.
3. **In Your Name** (below). **Built.**
4. **Holloway's Last Stand** (below). It replaces The Healer's Debt. **Built.**
5. **Two of a Kind** (the finale, below). After it the poster of Colton comes down, so nobody takes one for the other any more.

Dropped: "The Healer's Debt", "A Seat in Empire", "Gulley Pass" and the story mission with One Eye Bill, who is now in Ned's Bottle.

### In Your Name
Set at **Hecht Ranch**, at sunset. Most of it comes from Brush Fire in Gun Showdown on the PSP, told by a player who has it: no written source was found. There it is night, the goons are Hoodoo's, and it ends with an escort to Dodge, which is cut here.

- **Start:** a new poster on the board where the bounties hang. "Wanted: Colton White, for robbery, arson and murder. Last seen riding for Hecht Ranch. Dead: $500. Alive: not interested."
- Colton rides from the board to the ranch himself, as for any bounty, to hunt a man called Colton White.
- It starts like a bounty, but it is a story mission: it doesn't count as one, and the poster only hangs there after Holloway's Crusade.
1. **Three daughters,** each held by Seth's men. One on the plateau northwest of the farmhouse, by the steep hill that is a shortcut to Empire. One on the west side of the building south of the farmhouse. One in the barn. The rancher thinks Colton took them, until the first one tells him it was another man.
2. **The farmhouse:** the gang tries to burn it down with whiskey bombs. It has a health bar.
3. **The tree:** a scene shows the rancher's wife under a tree with a rope around her neck, and men around her. Ride there before they hang her. Wagons and boxes lie around as barricades.
4. **The way home:** bring her a horse, and ride back with her. Seth's men attack on the road.
5. **The farmhouse again:** it is under attack once more. The rancher now fights beside you with his shotgun, and has a health bar of his own.
- **End:** a wounded man sits against a fence and begs for his life. He gives away Seth's hideout: the Resistance's old one in River Canyon. He is the bribed guard from Night Train. He looks the same in both missions, and says so: "You let me live on that train. I should have told you then."
- **Last line:** the youngest daughter looks at Colton: "You came back?" He has no answer. Then, to himself: he is going to need allies for this, and had better talk to Many Wounds.
- **Fail:** the farmhouse burns down, the wife is hanged or killed, or the rancher dies. A checkpoint before each part.
- **Checked:** the ranch has the farmhouse, a barn you can walk into, a long bunkhouse and sheds. At sunset the sky is orange and the ground quite dark, so fire stands out. The game has men who throw whiskey bombs, a rancher, his wife and women's models. The Wrong Man already has a hanging with a time limit, and Moonshine a health bar on something that burns.
- **Built:** `mods/afterword`, `custom/m_in_your_name`. Eight checkpoints, pays $25. The tree, wagons and boxes are new, made by `hanging_tree.py`.
   - The men can only throw at people, so an unseen man stands at each wall of the farmhouse. Every bomb that breaks near it takes from its health bar.
   - The three daughters are Ruth, Clara and Annie, and the wife is Martha. The daughters share one face and dress, since the missions hold only one set of settlers' clothes for women.
   - Martha leads the way home and waits when Colton falls behind.

### Holloway's Last Stand
**Built** and tested part by part in a copy of the game, but not yet played through by hand.

- **Start:** Many Wounds at the Apache village, once In Your Name is done. Fights-at-Dawn is there too. Holloway has made camp where the railroad forks north of Empire, and he has a Gatling gun on a wagon. "Every horse we have is saddled. We ride straight at him."
- Pays $25, like the other story missions. A checkpoint at the start of each part.

1. **The assault.** Daytime, on horseback. Holloway's men hold a slope with overturned wagons and crates for cover, and one of them mans the Gatling gun on its wagon, above their second line. Colton rides at them from the north with Many Wounds and Fights-at-Dawn, the Blackfeet come from the west and the Apaches from the east: fourteen riders with the chiefs.
   - Three lines, one behind the other. When the gunner dies the gun is silent for a while, then the next man runs to it, three in all.
   - The chiefs can't die, the others can. They don't win it without Colton.
   - It uses Hard's damage: on Insane the gun kills him within five seconds in the open.
   - It ends when Colton takes the gun. He doesn't use it here: riding with it is saved for the finale. Holloway runs for it at that moment.
2. **The chase.** Holloway leaves his men and rides for it. Through the railroad tunnel to the river by Piper Lake, then, after a cut past the rocks, up the mountain.
   - He drops dynamite in his tracks, and two of his riders wait on the way.
   - **Fails** if he gets too far ahead, with a warning first.
3. **The duel.** On the mountain, at Joe Kragen's old camp, just the two of them. It changes twice:
   - **Rifle:** he shoots from cover among the cabins, hits hard, and moves when Colton gets close.
   - **Dynamite:** from two thirds of his health he throws it to drive Colton out of cover, and shoots when Colton runs.
   - **Sword:** at well under half his rifle is empty. He runs up to the narrow ledge at the very top and comes at Colton with the sabre. Two hits kill. There is no cover and little room to back away.
   - Both fights with him use Normal's damage, since on Insane his rifle and his sabre each kill with one hit.
4. **His end.** A scene on the ledge. He puts the two reports together: his guard said that Colton White emptied the box in Dodge, and his other men saw Colton White jump on the train after it had left. He never asked how one man does both, because he wanted Colton to be guilty.
5. **The grave.** A quiet scene. Many Wounds shows Colton the ruins of the Campbell house, and a small old cross beside it: **SETH CAMPBELL**. Nobody lies there. The scene ends on the cross, without an explanation.

**Lines** (the main ones; all of them are in the mission's `text.q`):
- Holloway, on the slope: "Shoot, you gutless bastards! They're only savages!"
- Many Wounds, at the start: "Ride for the gun, Colton! Nobody lives while it turns."
- Holloway, breaking through: "Hold them here! I've got gold to find."
- Holloway, at the duel: "No savages to hide behind up here, White."
- Holloway, with the sword: "I'm going to enjoy this. You won't."
- Holloway, dying: "You were on my train. And in Dodge. The same goddamn night." / (Colton) "I was only on the train, Captain." / "Then who the hell has my gold?" / (Colton) "I'm going to ask him."
- At the grave: (Colton) "There's a name on this cross. Seth Campbell." / (Many Wounds) "Your brother. The river took him before you could walk." / (Colton) "Did they find him?" / (Many Wounds) "No."

**What came up while building:**
- **The slope:** gentle up to the second line, then steep, with a cliff behind. The three lines stand on it as planned.
- **The chase** ends at the river. Beyond it a horse can't follow the way up the rocks.
- **The climb:** the trail is narrow, so Holloway keeps close to its middle, and turns back a little if he gets stuck. The ride ends just before Kragen's camp, where the last bend stops a horse.
- **No shotguns** among his men: on Insane one blast kills Colton from across the open ground.
- **The sabre** is a real one in his hand, not Reed's axe.
- **The ruins and the grave** are new, on the plains by the railroad.
- **Kragen's Stronghold** now says "Hardly a horse can make the climb".

### Two of a Kind
1. **The ride in.** It starts at the Apache village. Many Wounds drives, Colton is on Holloway's Gatling gun, and the Apaches ride alongside. Seth's riders attack all the way across the Badlands. (Not from Empire: that lies straight south of the hideout, so the way wouldn't cross the Badlands.)
2. **The cannon.** At the canyon stands the cannon the Resistance used in Take Down Hoodoo; Seth's men have it now. It hits the wagon. Many Wounds is thrown clear but wounded, and Colton goes on alone.
3. **On foot.** Colton fights his way up through the hideout, and first has to take the cannon. It is Defend the Hideout the other way round: every place you once held is now held against you.
4. **Seth.** A scene with the two of them alone, and few words. Seth: "Ned White found you. Nobody found me." Colton: "They put up a cross for you." Seth: "They buried me before I ever got started." Colton gives him the chance to walk away. He draws, and nobody says why.
5. **The duel.** He fights the way Colton does, with the same weapons and slow motion of his own if that can be done.
6. **After.** Colton buries him under the cross that already has his name on it.

### Clues along the way
- **Night Train:** he has Colton's face, and uses his name. The guard knows a little too much about an empty box.
- **In Your Name:** the wounded man gives away the hideout.
- **Holloway's Crusade:** Holloway is sure he knows who robbed his train. "Someone out there is wearing my name."
- **Holloway's Last Stand:** two reports about one night that can't both be true, then the name on the cross.
- **Strangers,** as extras: the man in The Wrong Man heard the robber brag about "a place the law never found". The thief in Horse Thief was taking the horse to someone who is buying many of them.
- The story missions alone give enough to go on, so nobody can get stuck.

### Still to do in the finished missions
- **The bounty board:** the poster comes down after the finale.

### To check, before building any of it
- **The Gatling gun on a moving wagon: checked, works.** Colton rides along on the gun, turns and shoots while the horses gallop and take corners, and hits. He has to be kept from getting off. Still to try: a long ride over the Badlands' slopes, a driver on the wagon, and riders who keep up with it.
- **In Your Name:** an extra poster on the bounty board after 100%, a farmhouse that can burn, and a wife who rides along.
- **The hideout after the story:** whether the area can be used like the fort was. **Checked:** it is an area of its own, and three missions start there.
- **The cannon hitting the wagon** in a scene. **Checked:** the cannon, the wagon and a script that blows up a wagon are all in the game.
- **Many Wounds:** his model and voice are in two missions, so he can be copied like the others. (His name in the game's files is Loco.)
- **Checkpoints:** the finale is long. The rule so far is one, before the duel. I'd add one after the wagon is hit.

- Told with text, short camera scenes and existing recorded lines.
- **Spelling:** Fights-at-Dawn in subtitles, as in the game. Its objectives and map labels have no hyphens.

## 4. The characters
- **Seth: works.** He walks, aims, shoots and can kill Colton. His head is fixed to the head bone, so his face doesn't move: no lip movement in close-ups. **Built:** the mod tool can copy models out of cutscenes.
- **One Eye Bill: works,** with one line in a mod. His model did ship, in the unused opening mission. Pale blond hair, an eyepatch, a red shirt and a black leather vest.
- **Captain Holloway: built,** with a cavalry soldier's model from the flashbacks.

## 5. Strangers: small side missions you find by exploring
- No map icon until you have met them. You notice them first: shots, smoke, a shout, someone by the road.
- Each is short, played with your own Colton, and pays once per save. They open with the rest of the bonus game.
- Hard but not brutal, so there is something lighter between the story missions.
1. **The Hunter** (buffalo hunt, already made): you come across him shooting at a buffalo in the Badlands. The game's free roam still has a leftover script for talking to him. Pays $5. **Built:** `mods/afterword`. He gets a map icon once you have met him. The replay list came with Night Train.
2. **Kragen's Stronghold:** Hoodoo Brown can't send Colton any more, since he dies in the story. Instead a mail rider lies shot where the path leaves the road below the mountain, and warns you off the Kragen boys. Pays $20. **Built:** `mods/afterword`; the mission itself is in `mods/minigames`, where Hoodoo Brown still sends you.
3. **Bad Debt:** set in Empire, since so much already happens in Dodge. Clean out a poker table there, and one of the players waits outside on his knees. The money you won was what he owed a loan shark, due today. **Built:** `mods/afterword`.
   - Walk with him to the loan shark behind the hotel. The talk goes wrong, and you have to keep him alive against the shark's men. Leaving him behind or letting him die fails the mission. Pays $20.
   - Only starts after you really win a table, so the mod needs poker. If you turn him down, he asks again after your next win.
4. **Fastest Gun:** a young gun in front of the Alhambra wants a duel. Every win brings a better one, ending with Caleb Rudd. **Built:** `mods/afterword`.
   - Three duels. Draw when the church bell rings: earlier, too late or walking closer loses. They shoot after 3.0, 2.3 and 1.7 seconds. Pays $30.
5. **Ned's Bottle:** One Eye Bill, an outlaw who used to drink with Ned at the Alhambra, has kept a bottle to share with him, and a letter. He and Colton take the bottle to the place where Ned died. No fighting until someone else turns up. It opens after the finale, as a quiet epilogue. **Built:** `mods/afterword`, at the wreck of the Morning Star, with bounty hunters who are after Bill. Pays $10. Until the finale exists nothing sets `AFTERWORD_FINALE_DONE`; set `afterword_ned_early` to 1 to play it now.
   - "I never was much of a father. But he never once made me feel it. If I don't make it back, Bill, have one with him for me."
6. **The Empire Bank:** based on Rob Empire Bank from Gun Showdown on the PSP. **Chavez** gives the job and rides along. Clay isn't in it: he got what he wanted when Magruder died. **Built:** `mods/afterword`, without the PSP mission's exact steps.
   - Soapy, two fingers short, keeps the teller busy. It starts with Chavez by the road below Empire, on the spot where Jones waits with the cannon in Take Down Hoodoo. Colton rides in, goes down to the cellar through a door under the stairs and blows open the safe there. Then a shootout with the guards in the hall, and a ride back out over the bridge with Chavez. Four stages, pays $75.
   - The bank had no cellar and no way behind its counter. The cellar is new, made by `bank_safe.py` far below the town, and so is the safe, with the textures of the one on the Morning Star. Soapy's body and head come from the cutscenes: his face doesn't move.
7. **The Wrong Man** (Dodge): a man is about to hang for a robbery "Colton White" did. Shoot the rope from the water tower, then get him out of town alive. The robber was Seth, so it is also a clue for the main story. **Built:** `mods/afterword`, with the gallows from Soapy's hanging. Pays $15.
8. **The Preacher's Bell** (all that is left of a settlement): an old man rings a bell every evening, and it draws raiders. He won't stop, because his son is still out there. Hold out until dark; the last rider to come in is the son. **Built:** `mods/afterword`, at the house by the river below Empire. Shooting the son fails the mission. Pays $15.
9. **Bottle Shooter:** a bored drunk at Hecht Ranch is shooting at bottles on a water trough, and missing. He bets you $5 he can still beat you. **Built:** `mods/afterword`.
   - Ten bottles, you against him; each counts for whoever breaks it. A tie means another round.
   - He hits with 15% of his shots. When you win he offers a second round for $10 more. There was only water in the bottles, he is sober, and hits with 65%: about one bottle every 2.5 seconds. You can also take the $5 and leave.
   - Losing costs nothing. Shooting him fails the mission. Bottles broken from too close or with explosive rounds count for nobody.
10. **Horse Thief:** a man on foot waves you down on the open plains: "That's my horse!" The thief is already riding away. **Built:** `mods/afterword`.
   - Chase him, get him off the horse, and ride it back to its owner for $10. You can't keep it; there is already Reed's horse for that.
   - It fails if the horse or the owner dies, or the thief gets too far away.
   - Reuses the checks for the horse from the Shifty Scholz bounty. That one is a fight with a gang, this is one rider and a chase.
11. **Moonshine:** after the mission of the same name in Gun Showdown on the PSP, rebuilt from a player's description of it. The **federal marshal** at Empire's jail gives the job instead of Pancho, since Hoodoo is dead. **Built:** `mods/afterword`. Pays $75, with a checkpoint at every step.
   - Grab the seller in the alley, drag him to the cell, and hit him three times until he talks. If he dies, the mission fails.
   - Five stills: the ledge above Piper Lake, the east rock in the canyons, the mine in the Badlands, below the ledge where the coach lost its wheel, and by the hut near the Apache camp. Only whiskey bombs hurt them, three for each. There is a crate of them at every still but the third.
   - The third is a trap: 25 seconds to get out of the mine. After that, 100 seconds to reach the fourth. Irish rides around the last one.
   - The stills, tents, wagons, the chair and the fuse are new, made by `moonshine_stills.py`. Horses can't find their way in front of the mine, so in that scene the script moves them.
12. **Outhouse Trouble** (Magruder's mine): **Jasper Finch** sold a dozen men the same map to Magruder's gold. It left by train long ago. Now he is locked in the outhouse in the yard, and comments on the fight through the door. **Built:** `mods/afterword`. Pays $20.
   - Three waves: two men who argue with him at the door, then four, then five with Big Walt, who bought two maps. From the second on, the door has a meter, and it empties while somebody kicks it.
   - It isn't at Hecht Ranch, where the game's only outhouse stands, because Bottle Shooter is there. This one is new, made by `outhouse.py`, and stands in free roam too.

Maybe later:
- **Didn't Get the Word:** a few of Magruder's soldiers still hold a pass with a cannon, because nobody told them he is dead.
- **Claim Jumpers:** an old prospector's mine has been taken over. Clear it out in the dark with little ammunition.

## 6. Challenges and rewards
- **Challenge board** in the town square of Empire, on the map from the start of the bonus game. It is for minigames only; Kragen's Stronghold and Bottle Shooter are side quests. **Built:** `mods/afterword`, made by `challenge_board.py`. $25 once for each, then a best score to beat.
   - **Bear Hunt:** after the PSP version's challenge. Five minutes, by the Blackfoot camp in the mountain pass (`Z_Hunt`), which is empty meanwhile. One bear at a time, then two, then three; every fifth has three times the health. The prize is for 15.
   - **Hollister's Dynamite Run:** the prize is for 15. No whiskey for kills any more.
   - **Showdown in Dodge:** the prize is for finishing it. It has no score.
- Maybe later: Endless Showdown and Boss Rush.

## 7. Gun store in Dodge
- Opens once the bonus game is unlocked. **Built:** the gunsmith stands outside the shop with the GUNSMITH sign, and uses the general store's menu.
- **Colt 1855 revolving rifle:** 6 shots, the hardest hitting of all. **Henry 1860:** 16 shots, fires very fast, as much damage per shot as Ned's Ferguson. Henry about $300, Colt about $400.
- **Third-level upgrades,** $150 to $250 each. Today's upgrades stop at level two and cost $15 to $55. Ideas: faster rifle and pistol reloads, another flask gulp, more dynamite, a tougher horse.
- **Pictures:** both have finished, unused inventory pictures.
- **Ammo display:** nothing unused fits, but the existing ones do. The Colt gets the revolver's turning six-shot cylinder, the Henry the Winchester's display. The game already mixes them this way: the Volcanic pistol uses the rifle display.
- **Models:** at first they borrow existing rifles in Colton's hands. The aim is a model of its own for every new weapon, as a later job. The mod tool can't make weapon models yet, so that needs its own check first.
- **Strength:** both are better than Ned's Ferguson, which stays as it is. Per shot the Ferguson does 200 damage, the Henry 200 and the Colt 300; counting reloads that is about 250, 500 and 380 a second.
- **Money:** each story mission pays about $25. The rifles stay expensive and optional; poker is the quick way to afford them, or to lose it all.

## 8. Order, with something to play after each step
**Built:** poker, The Hunter, Night Train, the gun store, Holloway's Crusade, In Your Name, Holloway's Last Stand, Bottle Shooter, Kragen's Stronghold as a stranger, and all the other strangers of section 5.

1. Two of a Kind. It has to set `AFTERWORD_FINALE_DONE`, for Ned's Bottle.
2. Challenges and rewards, then the new weapon models.

## Open questions
- Is $100 enough for the high-stakes table?
- What do you remember best from the PSP bank robbery that has to be in the Empire Bank?
