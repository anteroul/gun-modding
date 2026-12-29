// Seth, from the cutscene where the mayor of Empire is introduced. He isn't
// anywhere in the game itself. mod.txt copies the models.
ped_body = #append [
    {
        // Soapy after Magruder took two of his fingers, from the story's cutscenes.
        desc_id = Ped_Soapy_Fingers_Body
        mesh = "models/cutscenes/Soapy_Finger2_BODY.skin"
        no_random
    }
    {
        desc_id = Ped_Seth_Body
        mesh = "models/cutscenes/Seth_BODY.skin"
        no_random
    }
]
ped_m_head = #append [
    {
        desc_id = Ped_Soapy_Fingers_Head
        mesh = "models/cutscenes/Soapy_HEAD_NoHat.skin"
        no_random
    }
    {
        desc_id = Ped_Seth_Head
        mesh = "models/cutscenes/seth_HEAD_MB.skin"
        no_random
    }
]
