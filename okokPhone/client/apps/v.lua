local L0_1, L1_1, L2_1
L0_1 = RegisterNUIServerCallback
L1_1 = "v:getAuth"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:getUsers"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:updateProfile"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:followUser"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:createPost"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:likePost"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:getUser"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:getPostsByUser"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:getPostsByTag"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:login"
L2_1 = 500
L0_1(L1_1, L2_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:register"
L2_1 = 500
L0_1(L1_1, L2_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:logout"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:updateProfile"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:getPosts"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:getShorts"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:likeShort"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:createChat"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:getChats"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:getMessages"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:sendMessage"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:getComments"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:likeComment"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:createComment"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:toggleFollow"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:createDM"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:createShort"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:deleteContent"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:getPostsBySearch"
L0_1(L1_1)
L0_1 = RegisterNUIServer
L1_1 = "v:openChat"
L0_1(L1_1)
L0_1 = RegisterNUIServer
L1_1 = "v:closeChat"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:donate"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:publishStory"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:getStories"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:getUsersWithStories"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:commentStory"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:deleteStory"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:likeStory"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "v:hasLikedStory"
L0_1(L1_1)
L0_1 = RegisterNetEventOK
L1_1 = "v:newUserStory"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = fetchNUI
  L2_2 = "v:newUserStory"
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEventOK
L1_1 = "v:receiveMessage"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = fetchNUI
  L2_2 = "v:receiveMessage"
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNuiCallback
L1_1 = "livestream:ready"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  IsCameraOpen = true
  AppUsingCamera = "v"
  L2_2 = animations
  L3_2 = L2_2
  L2_2 = L2_2.takePhotoAnim
  L2_2(L3_2)
  L2_2 = CameraControl
  L3_2 = L2_2
  L2_2 = L2_2.CreateCamera
  L2_2(L3_2)
  L2_2 = SetNuiFocus
  L3_2 = true
  L4_2 = true
  L2_2(L3_2, L4_2)
  L2_2 = SetNuiFocusKeepInput
  L3_2 = true
  L2_2(L3_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNuiCallback
L1_1 = "livestream:close"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = CameraControl
  L3_2 = L2_2
  L2_2 = L2_2.DestroyCamera
  L2_2(L3_2)
  L2_2 = triggerServerEvent
  L3_2 = "livestream:endStream"
  L2_2(L3_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "livestream:getStreams"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "livestream:startStream"
L0_1(L1_1)
L0_1 = RegisterNUIServer
L1_1 = "livestream:endStream"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "livestream:joinStream"
L0_1(L1_1)
L0_1 = RegisterNUIServer
L1_1 = "livestream:updateThumbnail"
L0_1(L1_1)
L0_1 = RegisterNUIServer
L1_1 = "livestream:leaveStream"
L0_1(L1_1)
L0_1 = RegisterNUIServer
L1_1 = "livestream:sendComment"
L0_1(L1_1)
L0_1 = RegisterNUIServer
L1_1 = "livestream:pauseStream"
L0_1(L1_1)
L0_1 = RegisterNUIServer
L1_1 = "livestream:resumeStream"
L0_1(L1_1)
L0_1 = RegisterNUIServer
L1_1 = "livestream:sendOffer"
L0_1(L1_1)
L0_1 = RegisterNUIServer
L1_1 = "livestream:sendAnswer"
L0_1(L1_1)
L0_1 = RegisterNUIServer
L1_1 = "livestream:sendIceCandidate"
L0_1(L1_1)
L0_1 = RegisterNetEventOK
L1_1 = "v:newAccount"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = fetchNUI
  L2_2 = "v:newAccount"
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEventOK
L1_1 = "livestream:paused"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = fetchNUI
  L2_2 = "livestream:paused"
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEventOK
L1_1 = "livestream:resumed"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = fetchNUI
  L2_2 = "livestream:resumed"
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEventOK
L1_1 = "livestream:receiveComment"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = fetchNUI
  L2_2 = "livestream:receiveComment"
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEventOK
L1_1 = "livestream:receiveOffer"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = fetchNUI
  L2_2 = "livestream:receiveOffer"
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEventOK
L1_1 = "livestream:receiveAnswer"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = fetchNUI
  L2_2 = "livestream:receiveAnswer"
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEventOK
L1_1 = "livestream:receiveIceCandidate"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = fetchNUI
  L2_2 = "livestream:receiveIceCandidate"
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEventOK
L1_1 = "livestream:streamEnded"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = fetchNUI
  L2_2 = "livestream:streamEnded"
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEventOK
L1_1 = "livestream:participantLeft"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = fetchNUI
  L2_2 = "livestream:participantLeft"
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end
L0_1(L1_1, L2_1)
