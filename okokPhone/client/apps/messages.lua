local L0_1, L1_1, L2_1
L0_1 = RegisterNUIServerCallback
L1_1 = "messages:addParticipantToChat"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "messages:sendMessage"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "messages:createChat"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "messages:getChats"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "messages:getChatMessages"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "messages:deleteChat"
L0_1(L1_1)
L0_1 = RegisterNetEventOK
L1_1 = "messages:receiveMessage"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = okPrint
  L2_2 = "Received message"
  L1_2(L2_2)
  L1_2 = okDebug
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = fetchNUI
  L2_2 = "messages:receiveMessage"
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end
L0_1(L1_1, L2_1)
