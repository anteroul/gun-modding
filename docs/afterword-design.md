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
- **The first Colton.** Before he married, Dr. Campbell had a son with a saloon girl in Dodge and named him Colton. She left the baby at the orphanage there and moved on. From another town she wrote to Campbell that he had died, so he had no reason to look for him close by.
- **The second Colton.** Campbell mourned him. When his wife had a boy two or three years later, he gave him the same name, as people often did then. That boy is our Colton.
- **Growing up:** the first Colton had nothing but a paper with his name on it, and his father's. He believed that his father had left him at the orphanage. He never met him.
- **The likeness:** they had different mothers, but both take after their father. Many Wounds says so at the grave.
- **The house:** the orphanage was not far from it. As a boy of seven or eight he found the Campbell house. Before he could knock, he heard someone call "Colton!", and another boy came running. He left without knocking. After that he called himself **Seth**.
- **What he wants:** the name, and everything that came with it: a father, a rescue, a legend. Then Colton White became a hero, and he set out to take it back.
- **What he gets wrong:** two things.
  - He thinks he was thrown away and replaced. His father believed he was dead, and never forgot him.
  - He thinks the Apaches killed his father. It was Magruder, who spread that story himself, and all of Dodge believed it. So to him Colton, who rides with the Apaches, is a traitor to the name.
- **How he found him:** Magruder's wanted posters. Seth saw his own face on one, over the name Colton. "White" didn't fool him: he had seen that boy at the house.
- **How he knew about the gold:** he bribed one of the guards, the one Colton meets at the end of Night Train. Seth used the name Colton White with him too. He never worked for Holloway, and Holloway has never heard of him.
- **What the gold is for:** men and horses. That is how a man without a name has a gang by the time of In Your Name, and why someone is buying horses in Horse Thief.
- **Who knew:** Many Wounds. Campbell had treated him, and told him about the first son who died. He never knew that the boy was alive.

### Why Colton goes after him
- The name alone isn't enough, so it's what Seth does with it. He can't get his life back, so he ruins the one Colton got: every crime is signed "Colton White".
- Seth has his own reason: he hates Colton for living the life he should have had, and for being friends with the people he thinks killed their father.
- It gets worse each time: a robbery, then the attack on the fort that follows from it, then a settlement full of innocent people.
- Colton sets out to stop him, not to kill him. Because of the grave he gives him one chance to walk away. Seth draws first.

### How one thing leads to the next
1. Seth sees his own face on a poster, buys a guard and empties the strongbox before the train leaves Dodge.
2. Colton stops the train and finds nothing. The guard blames him: "He had your face." He keeps quiet about the bribe.
3. The same guard tells Holloway that Colton White took the gold. Holloway attacks the fort.
4. The attack fails and Colton is still a hero. So Seth goes after the name itself: the poster, and Hecht Ranch.
5. The guard, now one of Seth's men, lies wounded at the ranch. Colton learns two things: the other man's name, and where he hides.
6. He can't go there yet. The canyon can't be taken without a heavy gun, and the Apaches won't leave their village while Holloway is still out there. So Holloway comes first, and his Gatling gun with him.
7. At the grave Colton learns who Seth is. Now he goes to talk, not only to fight.

### The two papers
- Seth has always carried one paper: his name and his father's, in his mother's hand.
- Campbell kept her letter, the one that says his son had died. Many Wounds found it in the ruins, and gives it to Colton at the grave.
- In the finale Colton holds it out. It is the same handwriting. So Seth has proof that his father was lied to and never threw him away, and doesn't have to take Colton's word for it.
- He understands, and draws anyway: without his hatred he has nothing left. Colton buries both papers with him.

### The hint about the real game
- **Checked:** the hero's name was Seth early in development. The files still have his old look, and the hero as a child is called `BabySeth`. That child's model itself isn't in the game's archives.
- So Seth really was the first Colton, and was dropped. His lines are true in both senses:
  - "It was my name first."
  - "They buried me before I ever got started."
- One or two of these at most. Someone who doesn't know the history should only hear a jealous brother.

### Missions
1. **Night Train.** The railroad is finished, and Magruder's last gold leaves on it at night. Colton finds the safe empty, and the last guard swears Colton White already robbed it. **Built:** Pat Denton sends you, and it pays $25.
   - It closes earlier that night: the train leaves Dodge, and Seth stands beside the track and watches it go.
   - Only the last guard knew that the box was empty, since he was paid to look away. The others fought for it because nobody had told them.
2. **Holloway's Crusade.** Captain Holloway was in charge of that gold. Hollister was his friend. He is impulsive, greedy, zealous and sadistic, swears a lot, and hates Indians, whom he calls savages. He sees the gold as his own since Magruder died, and is sure that Colton stole it. Defend the fort with Fights-at-Dawn. **Built.**
   - Holloway never fights here. At the gate he calls Colton a thief, sends his men in and rides away unhurt. To him the gold was his own once Magruder was dead.
   - Then the gate is blown in, and his men come in three waves: riders, men on foot with dynamite, and his best men, who take the most to bring down.
   - He gets away, still sure that Colton robbed his train.
3. **In Your Name** (below). **Built.**
4. **Holloway's Last Stand** (below). It replaces The Healer's Debt. **Built.**
5. **Two of a Kind** (the finale, below). After it the poster of Colton comes down, so nobody takes one for the other any more.

Dropped: "The Healer's Debt", "A Seat in Empire", "Gulley Pass" and the story mission with One Eye Bill, who is now in Ned's Bottle.

### In Your Name
Set at **Hecht Ranch**, at sunset. Most of it comes from Brush Fire in Gun Showdown on the PSP, told by a player who has it: no written source was found. There it is night, the goons are Hoodoo's, and it ends with an escort to Dodge, which is cut here.

- **Start:** a new poster on the board where the bounties hang. "Wanted: Colton White, for robbery, arson and murder. Last seen riding for Hecht Ranch. Dead: $500. Alive: not interested."
- It starts like a bounty, but it is a story mission: it doesn't count as one, and the poster only hangs there after Holloway's Crusade.
1. **Three daughters,** each held by Seth's men. One on the plateau northwest of the farmhouse, by the steep hill that is a shortcut to Empire. One on the west side of the building south of the farmhouse. One in the barn. The rancher thinks Colton took them, until the first one tells him it was another man.
2. **The farmhouse:** the gang tries to burn it down with whiskey bombs. It has a health bar.
3. **The tree:** a scene shows the rancher's wife under a tree with a rope around her neck, and men around her. Ride there before they hang her. Wagons and boxes lie around as barricades.
4. **The way home:** bring her a horse, and ride back with her. Seth's men attack on the road.
5. **The farmhouse again:** it is under attack once more. The rancher now fights beside you with his shotgun, and has a health bar of his own.
- **End:** a wounded man sits against a fence and begs for his life. He gives away Seth's hideout: the Resistance's old one in River Canyon. He is the bribed guard from Night Train. He looks the same in both missions, and says so: "You let me live on that train. I should have told you then."
- **Last line:** the youngest daughter looks at Colton: "You came back?" He has no answer.
- **Fail:** the farmhouse burns down, the wife is hanged or killed, or the rancher dies. A checkpoint before each part.
- **Checked:** the ranch has the farmhouse, a barn you can walk into, a long bunkhouse and sheds. At sunset the sky is orange and the ground quite dark, so fire stands out. The game has men who throw whiskey bombs, a rancher, his wife and women's models. The Wrong Man already has a hanging with a time limit, and Moonshine a health bar on something that burns.
- **Built:** `mods/afterword`, `custom/m_in_your_name`. Seven checkpoints, pays $25. The tree, wagons and boxes are new, made by `hanging_tree.py`.
   - The men can only throw at people, so an unseen man stands at each wall of the farmhouse. Every bomb that breaks near it takes from its health bar.
   - The three daughters are Ruth, Clara and Annie, and the wife is Martha. The daughters share one face and dress, since the missions hold only one set of settlers' clothes for women.
   - Martha leads the way home and waits when Colton falls behind.

### Holloway's Last Stand
**Built** and tested part by part in a copy of the game, but not yet played through by hand.

- **Start:** Many Wounds at the Apache village, once In Your Name is done. Fights-at-Dawn is there too. Holloway has made camp where the railroad forks north of Empire, and he has a Gatling gun on a wagon. "He sent his riders out to look for you. The gun is nearly alone. We go before the sun is up."
- Pays $25, like the other story missions. A checkpoint at the start of each part.

1. **The gun.** Just before sunrise. The wagon stands by the tracks with five guards, away from the tents. Colton goes in alone, with the bow or the knife if he wants it quiet. A shot doesn't fail the mission, but wakes the camp: eight more men come.
   - Then he gets on the gun and holds the wagon while the riders come back over the tracks. It stands still here. Riding with it is saved for the finale.
   - **Fails** if the wagon is blown up.
2. **The stand.** Sunrise. Holloway's men fall back up the slope, with the cliff behind them. The Blackfeet circle on one side and the Apaches on the other. Colton goes up on foot, through three lines: overturned wagons, dead horses, and crates around Holloway's tent.
   - Between the lines Holloway shouts at his own men. At the second one of them throws his rifle down, and Holloway shoots him for it.
   - The allies thin out the men but don't win it alone: nobody goes up past the line that Colton is at.
   - **Fails** if Fights-at-Dawn dies.
3. **The chase.** Holloway cuts a horse loose and breaks through. Colton takes the nearest one. Through the railroad tunnel to the river by Piper Lake, then, after a cut past the rocks, up the mountain.
   - He drops dynamite in his tracks, and two of his riders wait on the way.
   - **Fails** if he gets too far ahead, with a warning first.
4. **The duel.** On the mountain, at Joe Kragen's old camp, just the two of them. It changes twice:
   - **Rifle:** he shoots from cover among the cabins, hits hard, and moves when Colton gets close.
   - **Dynamite:** from two thirds of his health he throws it to drive Colton out of cover, and shoots when Colton runs.
   - **Sword:** at well under half his rifle is empty. He runs up to the narrow ledge at the very top and comes at Colton with the sabre. Two hits kill. There is no cover and little room to back away.
   - Both fights with him use Normal's damage, since on Insane his rifle and his sabre each kill with one hit.
5. **His end.** A scene on the ledge. He puts the two reports together: his guard said that Colton White emptied the box in Dodge, and his other men saw Colton White jump on the train after it had left. He never asked how one man does both, because he wanted Colton to be guilty.
6. **The grave.** A quiet scene. Many Wounds shows Colton the ruins of the Campbell house, and a small old grave beside it: **COLTON CAMPBELL**. Nobody lies in it: Campbell only had the letter, and wanted somewhere to go. Many Wounds gives Colton that letter.

**Lines** (the main ones; all of them are in the mission's `text.q`):
- Holloway, on the slope: "Shoot, you gutless bastards! They're only savages!"
- Holloway, to the man who gives up: "Pick it up." / "No? Then die on your knees."
- Holloway, breaking through: "Hold them here! I've got gold to find."
- Holloway, at the duel: "No savages to hide behind up here, White."
- Holloway, with the sword: "I'm going to enjoy this. You won't."
- Holloway, dying: "You were on my train. And in Dodge. The same goddamn night." / (Colton) "I was only on the train, Captain." / "Then who the hell has my gold?" / (Colton) "I'm going to ask him."
- Many Wounds, at the grave: "The healer's first son. He gave you his name." / (Colton) "Then who is Seth?" / "Read it. She wrote that the boy was dead. I think she lied."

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
4. **Seth.** A scene with the two of them alone. Seth calls him a traitor who rides with their father's killers. Colton tells him the truth before the duel: Magruder killed their father, not the Apaches, and their father mourned the first Colton and put up a grave for him. He holds out the letter. Seth knows the handwriting, and draws anyway.
5. **The duel.** He fights the way Colton does, with the same weapons and slow motion of his own if that can be done.
6. **After.** Colton buries him in the grave that was already waiting for him. The marker doesn't need changing. The first Colton gets his name back, and ours stays a White, Ned's son.

### Clues along the way
- **Night Train:** he has Colton's face, and uses his name. The guard knows a little too much about an empty box.
- **In Your Name:** the wounded man gives away the hideout.
- **Holloway's Crusade:** Holloway is sure he knows who robbed his train. "Someone out there is wearing my name."
- **Holloway's Last Stand:** two reports about one night that can't both be true, then the grave and the letter.
- **Strangers,** as extras: the man in The Wrong Man heard the robber brag about "a place the law never found". The thief in Horse Thief was taking the horse to someone who is buying many of them.
- The story missions alone give enough to go on, so nobody can get stuck.

### Still to do in the finished missions
- **The bounty board:** the poster comes down after the finale. Everything else the story asks for is in the game, or belongs to Two of a Kind.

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
5. **Ned's Bottle:** One Eye Bill, an outlaw who used to drink with Ned at the Alhambra, has kept a bottle to share with him, and a letter. He and Colton take the bottle to the place where Ned died. No fighting until someone else turns up. It opens after the finale, since the letter tells how Ned knew the name. **Built:** `mods/afterword`, at the wreck of the Morning Star, with bounty hunters who are after Bill. Pays $10. Until the finale exists nothing sets `AFTERWORD_FINALE_DONE`; set `afterword_ned_early` to 1 to play it now.
   - "The Apache told me his name, and that there was one before him. I never told the boy. One lie was enough to carry."
6. **The Empire Bank:** based on Rob Empire Bank from Gun Showdown on the PSP. **Chavez** gives the job and rides along. Clay isn't in it: he got what he wanted when Magruder died. **Built:** `mods/afterword`, without the PSP mission's exact steps.
   - Soapy, two fingers short, keeps the teller busy. Colton goes behind the counter under the stairs and blows open the safe. Then a shootout with the guards, and a ride out over the bridge with Chavez. Three stages, pays $75.
   - The bank had no vault, so the safe is new, with the textures of the one on the Morning Star. Soapy's body and head come from the cutscenes: his face doesn't move.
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

Maybe later:
- **Didn't Get the Word:** a few of Magruder's soldiers still hold a pass with a cannon, because nobody told them he is dead.
- **Outhouse Trouble:** a man is stuck in an outhouse because two gunmen are waiting outside for him. He comments on the fight through the door.
- **Claim Jumpers:** an old prospector's mine has been taken over. Clear it out in the dark with little ammunition.

## 6. Challenges and rewards
- Medals and best scores for Hollister's Dynamite Run and Showdown in Dodge. Endless Showdown and Boss Rush as new ones.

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
