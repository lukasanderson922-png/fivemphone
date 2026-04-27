local L0_1, L1_1, L2_1
L0_1 = RegisterNUIServerCallback
L1_1 = "email:checkIfLoggedIn"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "email:getSentEmails"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "email:sendEmail"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "email:deleteEmail"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "email:readEmail"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "email:registerEmail"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "email:login"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "email:logout"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "email:getEmails"
L0_1(L1_1)
L0_1 = RegisterNUIServer
L1_1 = "email:triggerAction"
L0_1(L1_1)
L0_1 = RegisterNetEventOK
L1_1 = "email:triggerEvent"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.server
  if L1_2 then
    L1_2 = TriggerServerEvent
    L2_2 = A0_2.event
    L3_2 = A0_2.data
    L4_2 = A0_2.email_id
    L1_2(L2_2, L3_2, L4_2)
  else
    L1_2 = TriggerEvent
    L2_2 = A0_2.event
    L3_2 = A0_2.data
    L4_2 = A0_2.email_id
    L1_2(L2_2, L3_2, L4_2)
  end
end
L0_1(L1_1, L2_1)
