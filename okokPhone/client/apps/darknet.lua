local L0_1, L1_1, L2_1
L0_1 = RegisterNUIServerCallback
L1_1 = "darknet:autoLogin"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "darknet:register"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "darknet:login"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "darknet:logout"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "darknet:getUsers"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "darknet:getChats"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "darknet:getChatMessages"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "darknet:getListings"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "darknet:createChat"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "darknet:updatePassword"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "darknet:updateAvatar"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "darknet:sendMessage"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "darknet:createListing"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "darknet:removeListing"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "darknet:getChannels"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "darknet:createChannel"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "darknet:getChannelMessages"
L0_1(L1_1)
L0_1 = RegisterNUIServer
L1_1 = "darknet:leaveChannel"
L0_1(L1_1)
L0_1 = RegisterNUIServer
L1_1 = "darknet:sendChannelMessage"
L0_1(L1_1)
L0_1 = RegisterNUIServer
L1_1 = "darknet:updateChannels"
L0_1(L1_1)
L0_1 = RegisterNetEventOK
L1_1 = "darknet:receiveMessage"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = fetchNUI
  L2_2 = "darknet:receiveMessage"
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEventOK
L1_1 = "darknet:receiveChannelMessage"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = fetchNUI
  L2_2 = "darknet:receiveChannelMessage"
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end
L0_1(L1_1, L2_1)
