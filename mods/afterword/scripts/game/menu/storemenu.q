// The gunsmith in Dodge is a fourth store in the game's own store menu. What he
// sells is remembered with a flag instead of an inventory item, because the game
// only saves the upgrades it knows. needs is what Colton must have before he can
// buy one. The flags are in game\mission.q.
GunStoreItems = [
    [
        {
            name = Henry1860
            price = 300
            ItemStruct = weapons
            Title1 = "HENRY "
            Title2 = "RIFLE 1860"
            Line1 = "16 shots and"
            Line2 = "very fast, but"
            Line3 = "a lighter bullet."
            ui_damage = 5
            weapon = RIFLE_START
            flag = GUN_STORE_HENRY
            No_2nd_Item
            sound_script = STORE_SFX_BUY_BORING
        }
    ]
    [
        {
            name = Colt1855
            price = 400
            ItemStruct = weapons
            Title1 = "COLT REVOLVING "
            Title2 = "RIFLE 1855"
            Line1 = "Six heavy shots."
            Line2 = "Slow to reload."
            Line3 = "Kicks like a mule."
            ui_damage = 8
            weapon = joe_kragen_rifle
            flag = GUN_STORE_COLT
            No_2nd_Item
            sound_script = STORE_SFX_BUY_BORING
        }
    ]
    [
        {
            name = PistolSpeedLoader3
            price = 150
            ItemStruct = weapons
            Title1 = "PISTOL SPEED "
            Title2 = "LOADER 3"
            Line1 = "Reload your"
            Line2 = "pistol faster"
            Line3 = "than ever."
            ui_reload = 7
            Icon = WIL_shopD_speedloaderP2
            flag = GUN_STORE_PISTOL_LOADER
            needs = { type=dodgeupgrades item=speedloadp_2 }
            needs_text = "Get Loader 2 first."
            sound_script = STORE_SFX_BUY_DODGESPEEDLOADER
        }
        {
            name = RifleSpeedLoader3
            price = 200
            ItemStruct = weapons
            Title1 = "RIFLE SPEED "
            Title2 = "LOADER 3"
            Line1 = "Reload your"
            Line2 = "rifle faster"
            Line3 = "than ever."
            ui_reload = 7
            Icon = WIL_shopE_speedloaderR
            flag = GUN_STORE_RIFLE_LOADER
            needs = { type=empireupgrades item=speedloadr_2 }
            needs_text = "Get Loader 2 first."
            sound_script = STORE_SFX_BUY_DODGESPEEDLOADER
        }
    ]
    [
        {
            name = HealthSlot3
            price = 250
            ItemStruct = weapons
            Title1 = "3rd EXTRA "
            Title2 = "HEALTH SLOT"
            Line1 = "Another gulp"
            Line2 = "from your flask."
            Icon = WIL_shopD_health2
            flag = GUN_STORE_FLASK
            needs = { type=dodgeupgrades item=bonusswig_2 }
            needs_text = "Get the 2nd first."
            sound_script = STORE_SFX_BUY_HEALTH
        }
        {
            name = DynamiteSlot3
            price = 150
            ItemStruct = weapons
            Title1 = "3rd EXTRA "
            Title2 = "DYNAMITE SLOT"
            Line1 = "Carry two more"
            Line2 = "sticks of"
            Line3 = "dynamite."
            Icon = WIL_shopD_slot2
            flag = GUN_STORE_DYNAMITE
            needs = { type=empireupgrades item=dynamitecap_2 }
            needs_text = "Get the 2nd first."
            sound_script = STORE_SFX_BUY_BORING
        }
    ]
    [
        {
            name = HorseHealth2
            price = 200
            ItemStruct = weapons
            Title1 = "CAVALRY "
            Title2 = "HORSE CHOW"
            Line1 = "Even more health"
            Line2 = "for your horse."
            No_2nd_Item
            Icon = WIL_shopE_horsefeed
            flag = GUN_STORE_HORSE
            needs = { type=empireupgrades item=horsehealth_1 }
            needs_text = "Get the first chow."
            sound_script = STORE_SFX_BUY_DODGESPEEDLOADER
        }
    ]
]

// Does Colton have this already?
script store_item_owned
    <it>=(StoreItems [ <item_class> ] [ <item> ])
    if StructureContains structure=<it> flag
        if getGlobalFlag flag=(<it>.flag)
            return true
        endif
        return false
    endif
    if hero:heroinventory_hasitem type=(<it>.inv_type) item=(<it>.inv_item)
        return true
    endif
    return false
endscript


// Can he buy it, or does he need another one first?
script store_item_open
    <it>=(StoreItems [ <item_class> ] [ <item> ])
    if StructureContains structure=<it> needs
        if not hero:heroinventory_hasitem (<it>.needs)
            return false
        endif
    endif
    return true
endscript


// The game's own scripts from here on, with the gunsmith added.
script create_store_menu
    PushMangleChecksum checksum=mission
    change in_store=1
    SetScreenElementLock id=root_window off
    SetAnalogStickActiveForMenus 1
    do_actual_pause
    change game_stay_paused=1
    hide_panel_stuff
    change hide_hud=1
    hide_screen_effects
    if (WhichStore=0)
        change StoreItems=DodgeStoreItems
    endif
    if (WhichStore=1)
        change StoreItems=EmpireStoreItems
    endif
    if (WhichStore=2)
        change StoreItems=IndianStoreItems
    endif
    if (WhichStore=3)
        change StoreItems=GunStoreItems
    endif
    create_store_right_menu
    store_focus_right
    get_cash
    change displayed_cash=<Cash>
    display_cash
    PopMangleChecksum
endscript


script create_store_right_menu
    PushMangleChecksum checksum=mission
    if ScreenElementExists id=store_right_menu_anchor
        DestroyScreenElement id=store_right_menu_anchor
    endif
    SetScreenElementLock id=root_window off
    CreateScreenElement {
    id=store_right_menu_anchor
    type=ContainerElement
    parent=root_window
    just=[ left top ]
    pos=(288.0, 32.0)
    }
    switch WhichStore
        case 0
        case 3
            CreateScreenElement {
            parent=store_right_menu_anchor
            type=SpriteElement
            scale=(1.25, 0.875)
            texture=dodge_store_bg
            just=[ left top ]
            pos=(-288.0, -32.0)
            z_priority=1
            alpha=1.0
            }
        case 1
            CreateScreenElement {
            parent=store_right_menu_anchor
            type=SpriteElement
            scale=(1.25, 0.875)
            texture=empire_store_bg
            just=[ left top ]
            pos=(-288.0, -32.0)
            z_priority=1
            alpha=1.0
            }
        case 2
            CreateScreenElement {
            parent=store_right_menu_anchor
            type=SpriteElement
            scale=(1.25, 0.875)
            texture=indian_store_bg
            just=[ left top ]
            pos=(-288.0, -32.0)
            z_priority=1
            alpha=1.0
            }
    endswitch
    CreateScreenElement {
    id=store_right_menu
    parent=store_right_menu_anchor
    type=vmenu
    just=[ left top ]
    spacing_between=6
    event_handlers=[
    { pad_back store_exit_menu }
    ]
    }
    CreateScreenElement {
    type=ContainerElement
    id=store_helper_bar_anchor
    parent=store_right_menu_anchor
    pos=(-200.0, 375.0)
    just=[ center center ]
    }
    create_helper_text helper_text_elements=store_helper_text parent=store_helper_bar_anchor
    index=0
    item_class=0
    begin
        item=0
        item_bought=0
        if store_item_owned item_class=<item_class> item=<item>
            item_bought=1
        endif
        if not StructureContains structure=(StoreItems [ <item_class> ] [ <item> ]) No_2nd_Item
            if (<item_bought>)
                item=(<item> + 1)
            endif
            // Don't let one that he can't buy yet hide one that he can.
            if (<item>=0)
                if not store_item_open item_class=<item_class> item=0
                    if store_item_open item_class=<item_class> item=1
                        item=1
                    endif
                endif
            endif
        endif
        item_struct=(StoreItems [ <item_class> ] [ <item> ].ItemStruct)
        weaponparams=(<item_struct>.joe_kragen_rifle)
        if StructureContains structure=(StoreItems [ <item_class> ] [ <item> ]) weapon
            weaponparams=(<item_struct>.(StoreItems [ <item_class> ] [ <item> ].weapon))
        endif
        store_create_menu_item weaponparams=<weaponparams> item_class=<item_class> item=<item>
        store_right_menu:settags equipped_id=<id>
        index=(<index> + 1)
        item_class=(<item_class> + 1)
    repeat 5
    StartRendering
    wait 2 gameframes
    fadetoblack off time=0.0 alpha=1.0
    PopMangleChecksum
endscript


script store_create_menu_item
    PushMangleChecksum checksum=mission
    GetUniqueCompositeObjectID preferredid=StoreMenu
    get_cash
    if not store_item_open item_class=<item_class> item=<item>
        <Cash>= -1
    endif
    // The game's prices have two digits.
    <stat_x>=(60.0, 0.0)
    if (WhichStore=3)
        <stat_x>=(82.0, 0.0)
    endif
    item_bought=0
    if store_item_owned item_class=<item_class> item=<item>
        item_bought=1
    endif
    SetScreenElementLock id=store_right_menu off
    CreateScreenElement {
    id=<uniqueid>
    parent=store_right_menu
    type=ContainerElement
    dims=(256.0, 70.0)
    just=[ left top ]
    internal_just=[ left top ]
    event_handlers=[
    { focus store_item_focus params={ item_class=<item_class> item=<item> item_bought=<item_bought> } }
    { unfocus store_item_unfocus }
    { pad_choose handle_buy_item_request params={ franc=WhichStore item_class=<item_class> item=<item> id=<uniqueid> } }
    ]
    }
    <uniqueid>=<id>
    if (<item_bought>)
        CreateScreenElement {
        parent=<uniqueid>
        type=SpriteElement
        scale=(20.0, 4.4)
        texture=bg_fill_white
        just=[ left top ]
        rgba=(store_colors.sold_bg)
        z_priority=2
        }
    else
        if (((StoreItems [ <item_class> ] [ <item> ].price) > <Cash>))
            CreateScreenElement {
            parent=<uniqueid>
            type=SpriteElement
            scale=(20.0, 4.4)
            texture=bg_fill_white
            just=[ left top ]
            rgba=(store_colors.unavailable_bg)
            z_priority=2
            }
        else
            CreateScreenElement {
            parent=<uniqueid>
            type=SpriteElement
            scale=(20.0, 4.4)
            texture=bg_fill_white
            just=[ left top ]
            rgba=(store_colors.unselected_bg)
            z_priority=2
            }
        endif
    endif
    <uniqueid>:settags bg=<id>
    if GotParam unavailable
        SetScreenElementProps id=<id> rgba=(store_colors.unavailable_bg)
        SetScreenElementProps id=<uniqueid> not_focusable
    endif
    CreateScreenElement {
    parent=<uniqueid>
    type=SpriteElement
    scale=(8.0, 3.5)
    pos=(180.0, 15.0)
    texture=bg_fill_white
    just=[ left top ]
    rgba=[ 120 120 120 30 ]
    z_priority=2.5
    }
    CreateScreenElement {
    parent=<uniqueid>
    type=SpriteElement
    scale=(20.0, 0.8)
    texture=bg_fill_white
    just=[ left top ]
    rgba=(store_colors.selected_title_bg)
    z_priority=3
    alpha=0
    }
    <uniqueid>:settags title_bg=<id>
    if (<item_bought>)
        CreateScreenElement {
        parent=<uniqueid>
        type=SpriteElement
        texture=map_content_bg
        scale=(2.5, 1.1)
        just=[ left top ]
        rgba=(store_colors.selected_unavailable_body_bg)
        z_priority=2
        alpha=0
        scale360=0.5
        }
    else
        if ((StoreItems [ <item_class> ] [ <item> ].price) > <Cash>)
            CreateScreenElement {
            parent=<uniqueid>
            type=SpriteElement
            texture=map_content_bg
            scale=(2.5, 1.1)
            just=[ left top ]
            rgba=(store_colors.selected_unavailable_body_bg)
            z_priority=2
            alpha=0
            scale360=0.5
            }
        else
            CreateScreenElement {
            parent=<uniqueid>
            type=SpriteElement
            texture=map_content_bg
            scale=(2.5, 1.1)
            just=[ left top ]
            rgba=(store_colors.selected_body_bg)
            z_priority=2
            alpha=0
            scale360=0.5
            }
        endif
    endif
    <uniqueid>:settags selected_bg=<id>
    if StructureContains structure=(StoreItems [ <item_class> ] [ <item> ]) Title2
        FormatText textname=testText "%a%b" a=(StoreItems [ <item_class> ] [ <item> ].Title1) b=(StoreItems [ <item_class> ] [ <item> ].Title2)
    else
        FormatText textname=testText "%a" a=(StoreItems [ <item_class> ] [ <item> ].Title1)
    endif
    CreateScreenElement {
    parent=<uniqueid>
    type=textelement
    font=dialog
    text=<testText>
    just=[ left top ]
    rgba=(store_colors.unselected_title_text)
    pos=(4.0, -1.0)
    z_priority=4
    scale=(1.0, 0.6)
    }
    <uniqueid>:settags title_text=<id>
    if StructureContains structure=(StoreItems [ <item_class> ] [ <item> ]) Icon
        item_icon=(StoreItems [ <item_class> ] [ <item> ].Icon)
        scale=1.0
        icon_pos1=(309.0, 6.0)
        icon_pos2=(311.0, 8.0)
    else
        item_icon=(<weaponparams>.Icon)
        if StructureContains structure=<weaponparams> Icon
            if StructureContains structure=Store_Icon_Scale (<weaponparams>.Icon)
                scale=(Store_Icon_Scale.(<weaponparams>.Icon) * 0.8)
            else
                scale=0.8
            endif
        else
            scale=0.8
        endif
        icon_pos1=(309.0, 16.0)
        icon_pos2=(311.0, 18.0)
    endif
    if not GotParam unavailable
        if (<item_bought>)
            CreateScreenElement {
            parent=<uniqueid>
            type=SpriteElement
            just=[ right top ]
            pos=<icon_pos1>
            rgba=(store_colors.sold_item_icon)
            texture=<item_icon>
            scale=<scale>
            z_priority=3
            }
        else
            if ((StoreItems [ <item_class> ] [ <item> ].price) > <Cash>)
                CreateScreenElement {
                parent=<uniqueid>
                type=SpriteElement
                just=[ right top ]
                pos=<icon_pos1>
                rgba=(store_colors.unavailable_item_icon)
                texture=<item_icon>
                scale=<scale>
                z_priority=3
                }
            else
                CreateScreenElement {
                parent=<uniqueid>
                type=SpriteElement
                just=[ right top ]
                pos=<icon_pos1>
                rgba=(store_colors.item_icon)
                texture=<item_icon>
                scale=<scale>
                z_priority=3
                }
            endif
        endif
        if not (<item_bought>)
            if StructureContains structure=(StoreItems [ <item_class> ] [ <item> ]) ui_damage
                CreateScreenElement {
                parent=<uniqueid>
                type=textelement
                font=dialog
                pos=(<stat_x> + (0.0, 49.0))
                rgba=(store_colors.body_text)
                scale=(1.0, 0.4)
                just=[ left top ]
                text="DAMAGE"
                z_priority=3
                }
                store_create_stat_bar pos=(<stat_x> + (0.0, 59.0)) stat=(StoreItems [ <item_class> ] [ <item> ].ui_damage) parent=<uniqueid>
            endif
            if StructureContains structure=(StoreItems [ <item_class> ] [ <item> ]) ui_accuracy
                CreateScreenElement {
                parent=<uniqueid>
                type=textelement
                font=dialog
                pos=(<stat_x> + (0.0, 49.0))
                rgba=(store_colors.body_text)
                scale=(1.0, 0.4)
                just=[ left top ]
                text="ACCURACY"
                z_priority=3
                }
                store_create_stat_bar pos=(<stat_x> + (0.0, 59.0)) stat=(StoreItems [ <item_class> ] [ <item> ].ui_accuracy) parent=<uniqueid>
            endif
            if StructureContains structure=(StoreItems [ <item_class> ] [ <item> ]) ui_reload
                CreateScreenElement {
                parent=<uniqueid>
                type=textelement
                font=dialog
                pos=(<stat_x> + (0.0, 49.0))
                rgba=(store_colors.body_text)
                scale=(1.0, 0.4)
                just=[ left top ]
                text="RELOAD"
                z_priority=3
                }
                store_create_stat_bar pos=(<stat_x> + (0.0, 59.0)) stat=(StoreItems [ <item_class> ] [ <item> ].ui_reload) parent=<uniqueid>
            endif
        endif
    endif
    if (<item_bought>)
        FormatText textname=testText "SOLD"
        CreateScreenElement {
        parent=<uniqueid>
        type=textelement
        font=dialog
        text=<testText>
        just=[ left top ]
        rgba=(store_colors.sold_price_text)
        pos=(12.0, 40.0)
        z_priority=4
        scale=(1.2, 1.2)
        }
    else
        FormatText textname=testText "$%a" a=(StoreItems [ <item_class> ] [ <item> ].price)
        CreateScreenElement {
        parent=<uniqueid>
        type=textelement
        font=dialog
        text=<testText>
        just=[ left top ]
        rgba=(store_colors.unselected_price_text)
        pos=(12.0, 40.0)
        z_priority=4
        scale=(1.2, 1.2)
        }
    endif
    <uniqueid>:settags price_text=<id>
    PopMangleChecksum
    return id=<uniqueid>
endscript


script create_description item_class=0 item=0
    PushMangleChecksum checksum=mission
    get_cash
    if ScreenElementExists id=store_description_anchor
        DestroyScreenElement id=store_description_anchor
    endif
    SetScreenElementLock id=root_window off
    CreateScreenElement {
    type=ContainerElement
    parent=root_window
    id=store_description_anchor
    just=[ left top ]
    pos=(0.0, 0.0)
    }
    FormatText textname=testText ""
    if (WhichStore=0)
        FormatText textname=testText "Dodge"
    endif
    if (WhichStore=1)
        FormatText textname=testText "Empire"
    endif
    if (WhichStore=2)
        FormatText textname=testText "Indian"
    endif
    if (WhichStore=3)
        FormatText textname=testText "Dodge"
    endif
    CreateScreenElement {
    type=textelement
    parent=store_description_anchor
    id=store_location_text
    just=[ center top ]
    font=small
    pos=(140.0, 32.0)
    scale=(1.6, 1.8)
    z_priority=3
    rgba=(store_colors.description_font)
    text=<testText>
    }
    if (WhichStore=2)
        FormatText textname=testText "Trading Post"
    else
        FormatText textname=testText "General Store"
    endif
    if (WhichStore=3)
        FormatText textname=testText "Gunsmith"
    endif
    CreateScreenElement {
    type=textelement
    parent=store_description_anchor
    id=store_title_text
    just=[ left top ]
    font=small
    pos=(40.0, 64.0)
    scale=(1.6, 1.8)
    z_priority=3
    rgba=(store_colors.description_font)
    text=<testText>
    }
    display_cash
    temp_pos=(32.0, 156.0)
    CreateScreenElement {
    type=textelement
    parent=store_description_anchor
    id=store_desc_title1
    just=[ left top ]
    font=testtitle
    pos=<temp_pos>
    scale=(1.1, 1.2)
    z_priority=3
    rgba=(store_colors.description_font)
    text=(StoreItems [ <item_class> ] [ <item> ].Title1)
    }
    temp_pos=(<temp_pos> + (0.0, 32.0))
    if StructureContains structure=(StoreItems [ <item_class> ] [ <item> ]) Title2
        CreateScreenElement {
        type=textelement
        parent=store_description_anchor
        id=store_desc_title2
        just=[ left top ]
        font=testtitle
        pos=<temp_pos>
        scale=(1.1, 1.2)
        z_priority=3
        rgba=(store_colors.description_font)
        text=(StoreItems [ <item_class> ] [ <item> ].Title2)
        }
    endif
    temp_pos=(<temp_pos> + (0.0, 64.0))
    CreateScreenElement {
    type=textelement
    parent=store_description_anchor
    id=store_desc_line1
    just=[ left top ]
    font=testtitle
    pos=<temp_pos>
    scale=(1.2, 1.2)
    z_priority=3
    rgba=(store_colors.description_font)
    text=(StoreItems [ <item_class> ] [ <item> ].Line1)
    }
    temp_pos=(<temp_pos> + (0.0, 32.0))
    if StructureContains structure=(StoreItems [ <item_class> ] [ <item> ]) Line2
        CreateScreenElement {
        type=textelement
        parent=store_description_anchor
        id=store_desc_line2
        just=[ left top ]
        font=testtitle
        pos=<temp_pos>
        scale=(1.2, 1.2)
        z_priority=3
        rgba=(store_colors.description_font)
        text=(StoreItems [ <item_class> ] [ <item> ].Line2)
        }
    endif
    temp_pos=(<temp_pos> + (0.0, 32.0))
    if StructureContains structure=(StoreItems [ <item_class> ] [ <item> ]) Line3
        CreateScreenElement {
        type=textelement
        parent=store_description_anchor
        id=store_desc_line3
        just=[ left top ]
        font=testtitle
        pos=<temp_pos>
        scale=(1.2, 1.2)
        z_priority=3
        rgba=(store_colors.description_font)
        text=(StoreItems [ <item_class> ] [ <item> ].Line3)
        }
    endif
    temp_pos=(<temp_pos> + (0.0, 32.0))
    if not store_item_open item_class=<item_class> item=<item>
        CreateScreenElement {
        type=textelement
        parent=store_description_anchor
        id=store_desc_line4
        just=[ left top ]
        font=testtitle
        pos=<temp_pos>
        scale=(1.0, 1.2)
        z_priority=3
        rgba=(store_colors.description_font)
        text=(StoreItems [ <item_class> ] [ <item> ].needs_text)
        }
    endif
    PopMangleChecksum
endscript


script handle_buy_item_request
    if (store_await_confirm=0)
        item_bought=0
        if store_item_owned item_class=<item_class> item=<item>
            item_bought=1
        endif
        get_cash
        if not store_item_open item_class=<item_class> item=<item>
            <Cash>= -1
        endif
        if ((<item_bought>) || (StoreItems [ <item_class> ] [ <item> ].price > (<Cash>)))
            SetSpawnInstanceLimits max=1 management=kill_oldest
            PlaySound WWW_Knife_Swish_01
        else
            FireEvent type=unfocus target=store_right_menu
            if StructureContains structure=(StoreItems [ <item_class> ] [ <item> ]) Title2
                FormatText textname=testText "%a%b" a=(StoreItems [ <item_class> ] [ <item> ].Title1) b=(StoreItems [ <item_class> ] [ <item> ].Title2)
            else
                FormatText textname=testText "%a" a=(StoreItems [ <item_class> ] [ <item> ].Title1)
            endif
            HUD_fancy_message {
            title="CONFIRM PURCHASE"
            dims=(640.0, 128.0)
            brief=""
            buttons
            descrip=<testText>
            }
            create_fancy_message_menu_item { id=confirm_buy_btn
            text="BUY"
            hilite_scale= -0.5
            pad_choose_script=buy_item
            pad_choose_params={ franc=<franc> item_class=<item_class> item=<item> id=<id> }
            }
            create_fancy_message_menu_item { id=abort_buy_btn
            text="CANCEL"
            hilite_scale=1.0
            pad_choose_script=cancel_buy_item_request
            }
            FireEvent type=focus target=fancy_message_dialog
            change store_await_confirm=1
            SetScreenElementLock id=fancy_message_anchor on
            HUD_wait_for_fancy_message
            FireEvent type=focus target=store_right_menu
        endif
    endif
endscript


script buy_item
    if StructureContains structure=(StoreItems [ <item_class> ] [ <item> ]) sound_script
        if ScriptExists (StoreItems [ <item_class> ] [ <item> ].sound_script)
            SpawnScriptNow (StoreItems [ <item_class> ] [ <item> ].sound_script)
        else
            PlaySound West_SpinCylider
        endif
    else
        PlaySound West_SpinCylider
    endif
    change store_await_confirm=0
    HUD_close_fancy_message dont_restore_start dont_kill_analog
    add_cash amount=(0 - (StoreItems [ <item_class> ] [ <item> ].price))
    add_item_to_inventory=1
    if StructureContains structure=(StoreItems [ <item_class> ] [ <item> ]) inv_item
        if checksumequals a=<inv_item> b=noitem
            add_item_to_inventory=0
        endif
    else
        add_item_to_inventory=0
    endif
    if (<add_item_to_inventory>=1)
        hero:heroinventory_additem type=(StoreItems [ <item_class> ] [ <item> ].inv_type) item=(StoreItems [ <item_class> ] [ <item> ].inv_item) no_equip
    endif
    if StructureContains structure=(StoreItems [ <item_class> ] [ <item> ]) flag
        SetGlobalFlag flag=(StoreItems [ <item_class> ] [ <item> ].flag)
        gun_store_give_rifles
        gun_store_apply_upgrades
    endif
    hero:inventory_save_checkpoint
    hero:inventory_save_mission
    if (((<franc>)=0) && ((<item_class>)=0) && ((<item>)=0))
        BroadcastEvent type=STORE_broadcast_pickaxe_bought
    endif
    store_clear_menu
    create_store_menu
endscript
