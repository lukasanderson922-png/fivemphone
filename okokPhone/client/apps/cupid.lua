local L0_1, L1_1, L2_1
L0_1 = RegisterNUIServerCallback
L1_1 = "cupid:autoLogin"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "cupid:login"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "cupid:register"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "cupid:getUsers"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "cupid:getChats"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "cupid:getMessages"
L0_1(L1_1)
L0_1 = RegisterNUIServer
L1_1 = "cupid:closeChat"
L0_1(L1_1)
L0_1 = RegisterNUIServer
L1_1 = "cupid:logout"
L0_1(L1_1)
L0_1 = RegisterNUIServer
L1_1 = "cupid:like"
L0_1(L1_1)
L0_1 = RegisterNUIServer
L1_1 = "cupid:unmatch"
L0_1(L1_1)
L0_1 = RegisterNUIServer
L1_1 = "cupid:sendMessage"
L0_1(L1_1)
L0_1 = RegisterNUIServer
L1_1 = "cupid:leaveChat"
L0_1(L1_1)
L0_1 = RegisterNUIServer
L1_1 = "cupid:updateAvatar"
L0_1(L1_1)
L0_1 = RegisterNUIServer
L1_1 = "cupid:updatePreference"
L0_1(L1_1)
L0_1 = RegisterNUIServer
L1_1 = "cupid:updateName"
L0_1(L1_1)
L0_1 = RegisterNUIServer
L1_1 = "cupid:updateBio"
L0_1(L1_1)
L0_1 = RegisterNUIServer
L1_1 = "cupid:updatePictures"
L0_1(L1_1)
L0_1 = RegisterNetEventOK
L1_1 = "cupid:matched"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = fetchNUI
  L2_2 = "cupid:matched"
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEventOK
L1_1 = "cupid:receiveMessage"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = fetchNUI
  L2_2 = "cupid:receiveMessage"
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end
L0_1(L1_1, L2_1)
