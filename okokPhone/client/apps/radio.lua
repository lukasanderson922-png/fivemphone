local L0_1, L1_1, L2_1, L3_1
L0_1 = Ok
L0_1 = L0_1.require
L1_1 = "client.open.functions"
L0_1 = L0_1(L1_1)
L1_1 = RegisterNuiCallback
L2_1 = "work:joinRadioChannel"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = Config
  L2_2 = L2_2.Radio
  L2_2 = L2_2.JobLockedRadioChannels
  L2_2 = L2_2[A0_2]
  if not L2_2 then
    L2_2 = voiceHandler
    L2_2 = L2_2.setRadioChannel
    L3_2 = A0_2
    L2_2(L3_2)
    L2_2 = A1_2
    L3_2 = true
    return L2_2(L3_2)
  end
  L2_2 = L0_1
  L3_2 = L2_2
  L2_2 = L2_2.getJob
  L2_2 = L2_2(L3_2)
  L3_2 = Ok
  L3_2 = L3_2.table
  L3_2 = L3_2.contains
  L4_2 = Config
  L4_2 = L4_2.Radio
  L4_2 = L4_2.JobLockedRadioChannels
  L4_2 = L4_2[A0_2]
  L5_2 = L2_2.name
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = voiceHandler
    L3_2 = L3_2.setRadioChannel
    L4_2 = A0_2
    L3_2(L4_2)
    L3_2 = A1_2
    L4_2 = true
    return L3_2(L4_2)
  end
  L3_2 = notifyDI
  L4_2 = {}
  L4_2.app = "work"
  L5_2 = Locales
  L5_2 = L5_2.failed
  L4_2.title = L5_2
  L5_2 = Locales
  L5_2 = L5_2.not_allowed_to_use_this_channel
  L4_2.text = L5_2
  L4_2.duration = 3000
  L3_2(L4_2)
  L3_2 = A1_2
  L4_2 = false
  L3_2(L4_2)
end
L1_1(L2_1, L3_1)
L1_1 = RegisterNuiCallback
L2_1 = "exitRadio"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = voiceHandler
  L2_2 = L2_2.removePlayerFromRadio
  L2_2()
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L1_1(L2_1, L3_1)
L1_1 = RegisterNuiCallback
L2_1 = "getRadioChannel"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2
  L3_2 = voiceHandler
  L3_2 = L3_2.getRadioChannel
  L3_2 = L3_2()
  L2_2(L3_2)
end
L1_1(L2_1, L3_1)
L1_1 = AddEventHandler
L2_1 = "okokPhone:Client:radioActive"
function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = fetchNUI
  L2_2 = "radio:isSpeaking"
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end
L1_1(L2_1, L3_1)
L1_1 = AddEventHandler
L2_1 = "okokPhone:Client:radioIncoming"
function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = fetchNUI
  L2_2 = "radio:incomingTransmission"
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end
L1_1(L2_1, L3_1)
