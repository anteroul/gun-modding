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

### Who Seth is (proposal)
- **Twins.** In the game's flashback, Magruder kills the Campbells, and the mother's last words are "Hide yourselves." Two boys hid. Many Wounds found one and gave him to Ned: "Repay your debt with him." That boy became Colton White.
- **The other boy** crawled out after everyone had left. Holloway, then a young officer of Magruder's, picked him up and kept him as a stable boy. So Seth grew up among the men who killed his parents, and only learned that much later.
- **Why he uses the name:** when Magruder put a price on Colton's head, the posters had Seth's face too. He was shot at and hunted for things he never did. In the end he took the name along with the blame.
- **How he knew about the gold:** he had worked for Holloway for years, and knew the train.
- **What he wants:** everything Colton got instead of him: a father, a name, a story people tell.
- **Who knew:** Many Wounds saw two boys that day and only spoke of one. He has carried that since, and it is why he comes along at the end.

### The hint about the real game
- **Checked:** the hero's name was Seth early in development. The files still have his old look, and the hero as a child is called `BabySeth`. That child's model itself isn't in the game's archives.
- So Seth really was the first Colton. He should be able to say so without breaking the story:
  - "All this was meant for me. Then somebody changed their mind."
  - "I was here before you, brother. They just gave you my part."
  - Colton: "What's your name?" Seth: "Same as yours. You only got it later."
- One or two of these at most. Someone who doesn't know the history should only hear a jealous brother.

### Missions
1. **Night Train.** The railroad is finished, and Magruder's last gold leaves on it at night. Colton finds the safe empty, and the crew swears Colton White already robbed it. **Built:** Pat Denton sends you, it pays $25 and closes on a shot of Seth.
2. **Holloway's Crusade.** The gold was Captain Holloway's, and he blames Colton. Defend the fort with Fights at Dawn. **Built.**
3. **One Eye Bill.** An outlaw who used to drink with Ned at the Alhambra, and knew Jenny and Sadie there. He saw the robber, and for a moment took him for Colton. Reach his camp in the hills and hold it with him against Seth's gang.
4. **A Gun for the Wagon** (preparation, idea). Fights at Dawn has the fort's Gatling gun to spare. Bolt it to a wagon and bring it to Bill's camp, with the last of Holloway's men after it. You learn the wagon here, before it matters.
5. **Gulley Pass** (preparation, idea). A short, quiet one at night with Many Wounds: get past the lookouts, see how strong the hideout is, and get out unseen. On the way back he tells you there were two boys.
6. **Two of a Kind** (the finale, below).

"A Seat in Empire" is dropped. The clues below do its job.

### Finding the hideout
Seth has moved into the Resistance's old hideout in River Canyon, empty since Magruder fell. The player pieces that together over time:
- **Night Train:** he has Colton's face, and uses his name.
- **Holloway's Crusade:** the captain once had a stable boy who looked just like Colton. (A line to add to the built mission.)
- **One Eye Bill:** the gang always rides off the same way, up through Gulley Pass.
- **Strangers,** as extras: the man in The Wrong Man heard the robber brag about "a place the law never found". The thief in Horse Thief was taking the horse to someone who is buying many of them.
- **The last piece:** Pat Denton hears there is smoke over River Canyon again. Colton knows the place, since he once defended it himself.
- The story missions alone give enough to go on. The strangers' clues only add to them, so nobody can get stuck.

### Two of a Kind
1. **The ride in.** Bill drives, Colton is on the Gatling gun, and Many Wounds rides alongside with his Apaches. Seth's riders attack all the way up Gulley Pass.
2. **The cannon.** At the mouth of the canyon stands the cannon the Resistance used in Take Down Hoodoo; Seth's men have it now. Bill sees it first, pushes Colton off the wagon, and is still on it when it is hit. One short scene for both the wagon and Bill, so his death has a reason.
3. **On foot.** Colton fights his way up through the hideout, and first has to take the cannon. Many Wounds covers him from the cliffs. It is Defend the Hideout the other way round: every place you once held is now held against you.
4. **Seth.** A scene with the two of them alone. Everything above comes out here, in few and short lines.
5. **The duel.** He fights the way Colton does, with the same weapons and slow motion of his own if that can be done.
6. **After.** Colton buries him at the ruins of their parents' house, under his own name.

### To check, before building any of it
- **The Gatling gun on a moving wagon.** The biggest risk. The gun is made to stand still, and I found no mission that uses one on something that moves. If it doesn't work: the wagon stops at a few places along the pass, and you shoot from there.
- **The hideout after the story:** whether the area can be used like the fort was. **Checked:** it is an area of its own, and three missions start there.
- **The cannon hitting the wagon** in a scene. **Checked:** the cannon, the wagon and a script that blows up a wagon are all in the game.
- **Many Wounds:** his model and voice are in two missions, so he can be copied like the others. (His name in the game's files is Loco.)
- **Checkpoints:** the finale is long. The rule so far is one, before the duel. I'd add one after the wagon is hit.

- Told with text, short camera scenes and existing recorded lines.

## 4. The characters
- **Seth: works.** He walks, aims, shoots and can kill Colton. His head is fixed to the head bone, so his face doesn't move: no lip movement in close-ups. **Built:** the mod tool can copy models out of cutscenes.
- **One Eye Bill: works,** with one line in a mod. His model did ship, in the unused opening mission. Pale blond hair, an eyepatch, a red shirt and a black leather vest.
- **Captain Holloway: built,** with a cavalry soldier's model from the flashbacks.

## 5. Strangers: small side missions you find by exploring
- No map icon until you have met them. You notice them first: shots, smoke, a shout, someone by the road.
- Each is short, played with your own Colton, and pays once per save. They open with the rest of the bonus game.
- Hard but not brutal, so there is something lighter between the story missions.
1. **The Hunter** (buffalo hunt, already made): you come across him shooting at a buffalo in the Badlands. The game's free roam still has a leftover script for talking to him. Pays $5. **Built:** `mods/afterword`. He gets a map icon once you have met him. The replay list came with Night Train.
2. **Kragen's Stronghold** (already made): Hoodoo Brown can't send Colton any more, since he dies in the story. Instead a wounded man on the road below the mountain warns you off the Kragen boys. Pays $20.

3. **Bad Debt:** set in Empire, since so much already happens in Dodge. Clean out a poker table there, and one of the players is waiting for you outside. He isn't after a fight: the money you won was what he owed a loan shark, due today. He asks Colton to stand beside him while he begs for more time. You notice him because he is on his knees outside, crying into his hands. **Checked, works:** a begging animation from the marshal missions looks right for it. The game has no crying sound; Soapy's begging lines are the nearest, still to be listened to.
   - Walk with him to the loan shark. The talk goes wrong, and you have to keep him alive against the shark's men.
   - If he dies, the mission fails. If he lives, you get a share of what the loan shark leaves behind, about $20.
   - Only starts after you really win a table, so it needs poker installed. If you walk away, he asks again after your next win.
4. **Fastest Gun:** a stranger outside a saloon wants a duel. Every win brings a better one, ending with a named gunslinger.
5. **Ned's Bottle:** a bottle Bill had been saving to drink with Ned. No fighting until someone else turns up. Since Bill now dies in the finale, it opens after that: Colton finds the bottle at Bill's camp and takes it to the place where Ned died, for both of them.
6. **The Empire Bank:** not started.
   - Based on Rob Empire Bank from Gun Showdown on the PSP, with room for changes. **Chavez** gives the job and rides along. Clay isn't in it: he got what he wanted when Magruder died.
   - **Soapy** is in on it too, with two fingers missing, as Magruder left him. **Checked:** the body with two missing fingers is in the files, but only in cutscenes. It would be copied the way Seth was, so his face may not move.
   - **Checked:** the game has the bank in Empire as an area of its own, with counters, desks and teller cages. I haven't seen a vault in it yet. Chavez has a full model in several missions.
   - My suggestion: Soapy talks to the teller while Colton gets into position, then the vault, a shootout with the bank's guards, and a ride out of Empire with Chavez.
   - To do first: walk through the bank in the game, and get the PSP mission's steps from you or a video. I found no written walkthrough.
7. **The Wrong Man** (Dodge): a man is about to hang for a robbery "Colton White" did. Shoot the rope from the water tower, then get him out of town alive. The robber was Seth, so it is also a clue for the main story. Idea. The hanging in the unused Greenlight Intro may be useful for it.
8. **The Preacher's Bell** (a burned settlement): an old man rings a bell every evening, and it draws raiders. He won't stop, because his son is still out there. Hold out until dark; the last rider to come in is the son. Idea.
9. **Bottle Shooter:** a bored drunk at Hecht Ranch is shooting at bottles on a water trough, and missing. He bets you $5 he can still beat you. **Built:** `mods/afterword`.
   - Ten bottles, you against him; each counts for whoever breaks it. A tie means another round.
   - He hits with 15% of his shots. When you win he offers a second round for $10 more. There was only water in the bottles, he is sober, and hits with 65%: about one bottle every 2.5 seconds. You can also take the $5 and leave.
   - Losing costs nothing. Shooting him fails the mission. Bottles broken from too close or with explosive rounds count for nobody.
10. **Horse Thief:** a man on foot waves you down on the open plains: "That's my horse!" The thief is already riding away.
   - Chase him, get him off the horse, and ride it back to its owner for $10. You can't keep it; there is already Reed's horse for that.
   - It fails if the horse or the owner dies, or the thief gets too far away.
   - Reuses the checks for the horse from the Shifty Scholz bounty. That one is a fight with a gang, this is one rider and a chase.
   - To check first: that he can follow a route at full gallop without getting stuck.

Maybe later:
- **Didn't Get the Word:** a few of Magruder's soldiers still hold a pass with a cannon, because nobody told them he is dead.
- **Outhouse Trouble:** a man is stuck in an outhouse because two gunmen are waiting outside for him. He comments on the fight through the door.
- **Claim Jumpers:** an old prospector's mine has been taken over. Clear it out in the dark with little ammunition.

## 6. Challenges and rewards
- Medals and best scores for Hollister's Dynamite Run and Showdown in Dodge. Endless Showdown and Boss Rush as new ones.

## 7. Gun store in Dodge
- Opens once the bonus game is unlocked. **Built:** the gunsmith stands outside the shop with the GUNSMITH sign, and uses the general store's menu.
- **Colt 1855 revolving rifle:** 6 shots, hits hard, slow to reload. **Henry 1860:** 16 shots, fires fast, less damage per shot. Henry about $300, Colt about $400.
- **Third-level upgrades,** $150 to $250 each. Today's upgrades stop at level two and cost $15 to $55. Ideas: faster rifle and pistol reloads, another flask gulp, more dynamite, a tougher horse.
- **Pictures:** both have finished, unused inventory pictures.
- **Ammo display:** nothing unused fits, but the existing ones do. The Colt gets the revolver's turning six-shot cylinder, the Henry the Winchester's display. The game already mixes them this way: the Volcanic pistol uses the rifle display.
- **Models:** at first they borrow existing rifles in Colton's hands. The aim is a model of its own for every new weapon, as a later job. The mod tool can't make weapon models yet, so that needs its own check first.
- **Strength:** an alternative, not an upgrade. Neither beats Ned's Ferguson for damage per shot.
- **Money:** each story mission pays about $25. The rifles stay expensive and optional; poker is the quick way to afford them, or to lose it all.

## 8. Order, with something to play after each step
**Built:** poker, The Hunter, Night Train, the gun store, Holloway's Crusade, Bottle Shooter.

1. Horse Thief.
2. Kragen's Stronghold as a stranger.
3. One Eye Bill.
4. A test of the Gatling gun on a moving wagon, since the finale depends on it.
5. A Gun for the Wagon, then Gulley Pass.
6. Two of a Kind.
7. The Empire Bank.
8. The Wrong Man, The Preacher's Bell, Bad Debt, Fastest Gun and Ned's Bottle, one at a time.
9. Challenges and rewards, then the new weapon models.

## Open questions
- Are Seth and Colton twins, or is it better never explained?
- Two preparation missions, or only the one with the wagon?
- Is $100 enough for the high-stakes table?
- What do you remember best from the PSP mission that has to be in it?
