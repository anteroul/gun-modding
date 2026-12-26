// The game runs this at every checkpoint, once the inventory is loaded. Its
// own script plus the first line.
script weapons_set_default_equipped
    give_cut_weapons
    hero:Hero_GetThrownWeaponAmmo ThrownWeapon=dynamite
    printf "dynamite ammo=%a" a=<ammo>
    if (<ammo> > 0)
        if hero:heroinventory_hasitem type=thrown item=dynamite
            hero:heroinventory_equip type=thrown item=dynamite
        endif
    endif
    GetCurrentCheckpointName
    if (<stage>=M_hu_weapon_intro)
        hero:heroinventory_getitemsoftype type=pistol
        if (<array_size> > 0)
            hero:Hero_SetActiveWeapon type=pistol
        endif
    else
        hero:heroinventory_getitemsoftype type=(last_weapon_type)
        if (<array_size> > 0)
            hero:Hero_SetActiveWeapon type=(last_weapon_type)
        else
            hero:heroinventory_getitemsoftype type=rifle
            if (<array_size> > 0)
                hero:Hero_SetActiveWeapon type=rifle
            endif
        endif
    endif
endscript


// Waits for the first shotgun, the reward for the mission after Tom's lessons
// (m_ht). The buffalo there only come back when they're killed with the stock
// pistol, rifle or knife, so these weapons could leave none to finish with.
// The jail takes the shotgun away too, and these stay away until it's back.
script give_cut_weapons
    if not hero:heroinventory_hasitem type=shotgun item=SHOTGUN_01
        return
    endif
    give_cut_weapon type=pistol item=Colt_Navy_1851 ammo=(weapons.Colt_Navy_1851.bulletcapacity)
    give_cut_weapon type=rifle item=joe_kragen_rifle ammo=(weapons.joe_kragen_rifle.bulletcapacity)
    give_cut_weapon type=melee item=Club ammo=1
endscript


script give_cut_weapon
    if not hero:heroinventory_hasitem type=<type> item=<item>
        hero:heroinventory_additem type=<type> item=<item> ammo=<ammo> no_equip
    endif
endscript


// The game's own script, but the list grows when there are more weapons than
// it has room for: five pistols, three rifles or four melee weapons. More than
// four are squeezed to fit the screen.
script create_inv_right_menu choices=4
    if ScreenElementExists id=pause_right_menu_anchor
        DestroyScreenElement id=pause_right_menu_anchor
    endif
    hero:heroinventory_getitemsoftype type=<type>
    if (<array_size> > <choices>)
        <choices>=<array_size>
    endif
    <menu_scale>=(1.0, 1.0)
    if (<choices> > 4)
        <menu_scale>=(1.0, 0.8)
    endif
    SetScreenElementLock id=main_menu_anchor off
    CreateScreenElement {
    id=pause_right_menu_anchor
    type=ContainerElement
    parent=main_menu_anchor
    just=[ left top ]
    pos=(288.0, 24.0)
    scale=<menu_scale>
    }
    CreateScreenElement {
    id=pause_right_menu
    parent=pause_right_menu_anchor
    type=vmenu
    just=[ left top ]
    spacing_between=8
    event_handlers=[ { pad_back inv_focus_left } ]
    }
    hero:heroinventory_getitemsoftype type=<type>
    hero:heroinventory_getequipped type=<type>
    item_struct=(heroinventoryitems.<type>.ItemStruct)
    index=0
    begin
        if (<index> < <array_size>)
            weaponname=(<item_list> [ <index> ])
            weaponparams=(<item_struct>.<weaponname>)
            if (<weaponname>=<equipped_item>)
                inventory_create_menu_item weaponparams=<weaponparams> equipped type=<type> item=<weaponname>
                pause_right_menu:settags equipped_id=<id>
            else
                inventory_create_menu_item weaponparams=<weaponparams> type=<type> item=<weaponname>
            endif
        else
            inventory_create_menu_item weaponparams=Inventory_Weapon_Empty unavailable
        endif
        index=(<index> + 1)
    repeat <choices>
    DoScreenElementMorph id=pause_right_menu alpha=0.5 time=0.0
endscript
