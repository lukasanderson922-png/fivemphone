local L0_1, L1_1, L2_1, L3_1
L0_1 = Ok
L0_1 = L0_1.require
L1_1 = "client.open.functions"
L0_1 = L0_1(L1_1)
L1_1 = RegisterNetEvent
L2_1 = "esx:setJob"
L1_1(L2_1)
L1_1 = AddEventHandler
L2_1 = "esx:setJob"
function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = okDebug
  L2_2 = A0_2
  L1_2(L2_2)
end
L1_1(L2_1, L3_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "work:setDuty"
L1_1(L2_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "work:getBalance"
L1_1(L2_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "work:withdraw"
L1_1(L2_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "work:deposit"
L1_1(L2_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "work:getTeamOnline"
L1_1(L2_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "work:promoteMember"
L1_1(L2_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "work:fireMember"
L1_1(L2_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "work:getSocietyInvoices"
L1_1(L2_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "work:cancelInvoice"
L1_1(L2_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "work:abandonJob"
L1_1(L2_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "work:getJobsAvailable"
L1_1(L2_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "work:getNews"
L1_1(L2_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "work:updatePostFeatured"
L1_1(L2_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "work:createArticle"
L1_1(L2_1)
L1_1 = RegisterNUIServer
L2_1 = "work:toggleArticleFeatured"
L1_1(L2_1)
L1_1 = RegisterNUIServer
L2_1 = "work:deleteArticle"
L1_1(L2_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "work:getMessages"
L1_1(L2_1)
L1_1 = RegisterNUIServer
L2_1 = "work:leaveChat"
L1_1(L2_1)
L1_1 = RegisterNUIServer
L2_1 = "work:sendMessage"
L1_1(L2_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "work:getJobApplications"
L1_1(L2_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "work:sendJobApplication"
L1_1(L2_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "work:getInbox"
L1_1(L2_1)
L1_1 = RegisterNUIServer
L2_1 = "work:updateJobApplication"
L1_1(L2_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "work:getJobInbox"
L1_1(L2_1)
L1_1 = RegisterNUIServer
L2_1 = "work:sendEmail"
L1_1(L2_1)
L1_1 = RegisterNUIServer
L2_1 = "work:readEmail"
L1_1(L2_1)
L1_1 = RegisterNUIServer
L2_1 = "work:deleteEmail"
L1_1(L2_1)
L1_1 = RegisterNuiCallback
L2_1 = "work:canReadInbox"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L0_1
  L3_2 = L2_2
  L2_2 = L2_2.getJob
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = A1_2
    L4_2 = false
    L3_2(L4_2)
    return
  end
  L3_2 = Config
  L3_2 = L3_2.Work
  L3_2 = L3_2.jobEmails
  L3_2 = L3_2.list
  L4_2 = L2_2.name
  L3_2 = L3_2[L4_2]
  if L3_2 then
    L3_2 = Config
    L3_2 = L3_2.Work
    L3_2 = L3_2.jobEmails
    L3_2 = L3_2.list
    L4_2 = L2_2.name
    L3_2 = L3_2[L4_2]
    L3_2 = L3_2.minimumGrade
    L4_2 = L2_2.grade
    L3_2 = L3_2 <= L4_2
  end
  L4_2 = A1_2
  L5_2 = L3_2
  L4_2(L5_2)
end
L1_1(L2_1, L3_1)
L1_1 = RegisterNuiCallback
L2_1 = "work:getCharId"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2
  L3_2 = L0_1
  L4_2 = L3_2
  L3_2 = L3_2.getCharId
  L3_2, L4_2 = L3_2(L4_2)
  L2_2(L3_2, L4_2)
end
L1_1(L2_1, L3_1)
L1_1 = RegisterNuiCallback
L2_1 = "work:setGPS"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = SetNewWaypoint
  L3_2 = A0_2.x
  L4_2 = A0_2.y
  L2_2(L3_2, L4_2)
  L2_2 = notifyDI
  L3_2 = {}
  L3_2.app = "work"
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
L2_1 = "work:sendGPS"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = GetEntityCoords
  L3_2 = PlayerPedId
  L3_2, L4_2, L5_2, L6_2 = L3_2()
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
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
  L4_2 = triggerServerEvent
  L5_2 = "work:sendMessage"
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = A1_2
  L5_2 = {}
  L6_2 = L2_2.x
  L5_2.x = L6_2
  L6_2 = L2_2.y
  L5_2.y = L6_2
  L6_2 = L2_2.z
  L5_2.z = L6_2
  L4_2(L5_2)
end
L1_1(L2_1, L3_1)
L1_1 = RegisterNetEventOK
L2_1 = "work:receiveMessage"
function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = fetchNUI
  L2_2 = "work:receiveMessage"
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end
L1_1(L2_1, L3_1)
L1_1 = RegisterNetEventOK
L2_1 = "work:jobUpdated"
function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = notifyDI
  L2_2 = {}
  L2_2.app = "work"
  L3_2 = Locales
  L3_2 = L3_2.job_application
  L2_2.title = L3_2
  L3_2 = Locales
  L3_2 = L3_2.application_approved
  L2_2.text = L3_2
  L2_2.duration = 5000
  L1_2(L2_2)
  L1_2 = fetchNUI
  L2_2 = "closeApp"
  L3_2 = "work"
  L1_2(L2_2, L3_2)
end
L1_1(L2_1, L3_1)
L1_1 = RegisterNuiCallback
L2_1 = "work:getJob"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L0_1
  L3_2 = L2_2
  L2_2 = L2_2.getJob
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2
  L4_2 = L2_2
  L3_2(L4_2)
end
L1_1(L2_1, L3_1)
L1_1 = RegisterNuiCallback
L2_1 = "work:getJobGrades"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L0_1
  L3_2 = L2_2
  L2_2 = L2_2.getJobGrades
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2
  L4_2 = L2_2
  L3_2(L4_2)
end
L1_1(L2_1, L3_1)
L1_1 = RegisterNuiCallback
L2_1 = "work:checkCallsAvailability"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2
  L3_2 = LocalPlayer
  L3_2 = L3_2.state
  L3_2 = L3_2["okokPhone:canReceiveWorkCalls"]
  L3_2 = true == L3_2
  L2_2(L3_2)
end
L1_1(L2_1, L3_1)
