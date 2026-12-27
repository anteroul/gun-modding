// Room for the gunsmith's rifles, next to the four the game expects.
heroinventoryitems = #merge {
    rifle = {
        maxnumber = 6
        ItemStruct = weapons
        GetFunction = get_weapon_by_slot
        GetParams = { slot=rifle }
        EquipFunction = Equip_Weapon
        UnequipFunction = Unequip_Weapon
        NothingEquippedFunction = Handle_No_Weapon
        string = "Rifle"
        EquipSfxScript = GUN_SFX_EQUIP_RIFLE
    }
}

// The game's own script, but the list grows when there are more weapons than it has
// room for: three rifles. More than four are squeezed to fit the screen. The same
// as in cut-weapons.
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
