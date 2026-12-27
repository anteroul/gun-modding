// The game's own script, plus the pictures of the gunsmith's rifles. The others are
// loaded at startup too (load_textures_to_main_memory), and one that isn't there
// crashes the game when the rifle is drawn.
script load_pedicon
    LoadAsset #{ "Models\GameObjects\marker_location\marker_location.mdl" }
    LoadTexture "pausenew\inventory\inv_rifle_HENRY1860rep_152"
    LoadTexture "pausenew\inventory\inv_rifle_COLT1855revolving_159"
endscript
