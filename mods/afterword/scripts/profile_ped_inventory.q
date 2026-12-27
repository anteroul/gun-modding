// Joe Kragen's rifle under another name: the Colt has its old one, see weapon.q.
inventory_JoeKragen = {
    disarmable = true
    slots = [
        { item_carry_slot_id=fist carried_uses=-1 }
        { item_carry_slot_id=knife carried_uses=-1 }
        { item_carry_slot_id=rifle carried_uses=-1 }
        { item_carry_slot_id=explosive carried_uses=-1 }
    ]
    items = [
        { item_id=fist loaded_uses=-1 }
        { item_id=knife loaded_uses=-1 }
        { item_id=npc_kragen_rifle loaded_uses=-1 }
        { item_id=dynamite_throw loaded_uses=-1 }
    ]
}
