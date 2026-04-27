local L0_1, L1_1, L2_1, L3_1
L0_1 = Ok
L0_1 = L0_1.require
L1_1 = "client.open.functions"
L0_1 = L0_1(L1_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "services:openServiceChat"
L1_1(L2_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "services:getJobChats"
L1_1(L2_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "services:getMessages"
L1_1(L2_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "services:getMyServiceChatIds"
L1_1(L2_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "services:getServicesOnline"
L1_1(L2_1)
L1_1 = RegisterNUIServer
L2_1 = "services:openCustomerChat"
L1_1(L2_1)
L1_1 = RegisterNUIServer
L2_1 = "services:sendMessage"
L1_1(L2_1)
L1_1 = RegisterNUIServer
L2_1 = "services:leaveChat"
L1_1(L2_1)
L1_1 = RegisterNUIServer
L2_1 = "services:deleteChat"
L1_1(L2_1)
L1_1 = RegisterNetEventOK
L2_1 = "services:receiveMessage"
function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = fetchNUI
  L2_2 = "services:receiveMessage"
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end
L1_1(L2_1, L3_1)
L1_1 = RegisterNetEventOK
L2_1 = "services:chatClosed"
function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = fetchNUI
  L2_2 = "services:chatClosed"
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end
L1_1(L2_1, L3_1)
L1_1 = RegisterNuiCallback
L2_1 = "services:setGPS"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = SetNewWaypoint
  L3_2 = A0_2.x
  L4_2 = A0_2.y
  L2_2(L3_2, L4_2)
  L2_2 = notifyDI
  L3_2 = {}
  L3_2.app = "services"
  L3_2.title = "GPS"
  L4_2 = Locales
  L4_2 = L4_2.waypoint_set_on_map
  L3_2.text = L4_2
  L3_2.duration = 5000
  L2_2(L3_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L1_1(L2_1, L3_1)
L1_1 = RegisterNuiCallback
L2_1 = "services:getUserInfo"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L0_1
  L3_2 = L2_2
  L2_2 = L2_2.getCharId
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1
  L4_2 = L3_2
  L3_2 = L3_2.getJob
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = A1_2
    L5_2 = {}
    L6_2 = L3_2.name
    L5_2.job = L6_2
    L5_2.charId = L2_2
    L4_2(L5_2)
  else
    L4_2 = A1_2
    L5_2 = false
    L4_2(L5_2)
  end
end
L1_1(L2_1, L3_1)
L1_1 = RegisterNuiCallback
L2_1 = "services:sendGPS"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = GetEntityCoords
  L3_2 = PlayerPedId
  L3_2, L4_2, L5_2, L6_2, L7_2 = L3_2()
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  L3_2 = {}
  L3_2.text = ""
  L4_2 = {}
  L5_2 = L2_2.x
  L4_2.x = L5_2
  L5_2 = L2_2.y
  L4_2.y = L5_2
  L5_2 = L2_2.z
  L4_2.z = L5_2
  L3_2.gps = L4_2
  L4_2 = L0_1
  L5_2 = L4_2
  L4_2 = L4_2.getCharId
  L4_2 = L4_2(L5_2)
  L3_2.charId = L4_2
  L3_2.name = "you"
  L4_2 = triggerServerEvent
  L5_2 = "services:sendMessage"
  L6_2 = {}
  L6_2.id = A0_2
  L7_2 = L3_2.gps
  L6_2.gps = L7_2
  L7_2 = L3_2.text
  L6_2.text = L7_2
  L4_2(L5_2, L6_2)
  L4_2 = A1_2
  L5_2 = L3_2
  L4_2(L5_2)
end
L1_1(L2_1, L3_1)
