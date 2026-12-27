// Someone blown apart is left standing in the T-pose, and it's up to the effects to
// hide the body. The game skips those effects when they are far from the camera (60
// feet, for guns), so the body stayed there to see. Ned's Ferguson does it easily.
// Both are the game's own scripts, plus the wound_hide_far_body lines.
script Ped_Default_Dead_Script
    if not german
        if obj_distfromcamlessthan dist=Default_FX_Disable_Dist
            if GotParam gib
                gib <...>
            else
                if GotParam decapitation
                    if (<bone>=Bone_Head)
                        if (<weapon_type>=pistol || <weapon_type>=rifle || <weapon_type>=sharpshooter || <weapon_type>=shotgun)
                            range=(items.<weapon>.ranged_decapitation_dist)
                            shot_line=(<hit_pos> - <source_pos>)
                            NormalizeVector <shot_line>
                            if (<length>=<range> || <length> > <range>)
                                CreateHeadWoundParticles hit_pos=<hit_pos> hit_dir=<hit_dir>
                            else
                                MaybeDismember <...>
                            endif
                        else
                            MaybeDismember <...>
                        endif
                    else
                        MaybeDismember <...>
                    endif
                else
                    MaybeDismember <...>
                endif
            endif
        else
            wound_hide_far_body <...>
        endif
    else
        if GotParam gib
            hide
        endif
    endif
endscript


script Ped_Explosion_Dead_Script
    printf "/\/\/\ activate combat talker (Ped_Explosion_Dead_Script)"
    Ai_ActivateCombatTalker event_id=OnFire
    if not german
        if obj_distfromcamlessthan dist=DEFAULT_CANNON_FX_DISABLE_DIST
            GetUniqueCompositeObjectID preferredid=PedExplosion
            CreateGlobalFastParticleSystem name=<uniqueid> params_script=JOW_BloodExplosion01_fast_particle_params pos=<hit_pos>
            if obj_distfromcamlessthan dist=default_cannon_fx_reduce_dist
                if GotParam gib
                    gib <...> explosive
                else
                    ExplosiveDismember <...> explosive
                endif
            else
                wound_hide_far_body <...>
            endif
        else
            wound_hide_far_body <...>
        endif
    else
        if GotParam gib
            hide
        endif
    endif
endscript


script wound_hide_far_body
    if GotParam gib
        hide
        if obj_hascomponent targetable
            targetable_settargettype nottargetable
        endif
    endif
endscript
