local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = triggerClientEvent
L1_1 = RegisterServerCallback
L2_1 = "work:setDuty"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.getPlayerObject
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = Utils
  L4_2 = L3_2
  L3_2 = L3_2.setDuty
  L5_2 = L2_2
  L6_2 = A1_2
  L3_2(L4_2, L5_2, L6_2)
end
L1_1(L2_1, L3_1)
L1_1 = RegisterServerCallback
L2_1 = "work:getTeamOnline"
function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = Utils
  L2_2 = L1_2
  L1_2 = L1_2.getPlayerObject
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = Utils
    L3_2 = L2_2
    L2_2 = L2_2.getPlayerJobInfo
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
  end
  if not L2_2 then
    return
  end
  L3_2 = Utils
  L4_2 = L3_2
  L3_2 = L3_2.getPlayersByJob
  L5_2 = L2_2.name
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L5_2 = pairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
  for L9_2, L10_2 in L5_2, L6_2, L7_2, L8_2 do
    L11_2 = Utils
    L12_2 = L11_2
    L11_2 = L11_2.getPlayerSource
    L13_2 = L10_2
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = #L4_2
    L12_2 = L12_2 + 1
    L13_2 = {}
    L14_2 = Utils
    L15_2 = L14_2
    L14_2 = L14_2.getCharacterName
    L16_2 = L10_2
    L14_2 = L14_2(L15_2, L16_2)
    L13_2.name = L14_2
    L13_2.source = L11_2
    L14_2 = Utils
    L15_2 = L14_2
    L14_2 = L14_2.getPlayerJobInfo
    L16_2 = L10_2
    L14_2 = L14_2(L15_2, L16_2)
    L13_2.job = L14_2
    L14_2 = Phones
    L15_2 = L14_2
    L14_2 = L14_2.getPhoneNumber
    L16_2 = L11_2
    L14_2 = L14_2(L15_2, L16_2)
    L13_2.phoneNumber = L14_2
    L4_2[L12_2] = L13_2
  end
  return L4_2
end
L1_1(L2_1, L3_1)
L1_1 = RegisterServerCallback
L2_1 = "work:getBalance"
function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = Utils
  L2_2 = L1_2
  L1_2 = L1_2.getPlayerObject
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = Utils
    L3_2 = L2_2
    L2_2 = L2_2.getPlayerJobInfo
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
  end
  if not L2_2 then
    return
  end
  L3_2 = Utils
  L4_2 = L3_2
  L3_2 = L3_2.getSocietyBalance
  L5_2 = L2_2.name
  return L3_2(L4_2, L5_2)
end
L1_1(L2_1, L3_1)
L1_1 = RegisterServerCallback
L2_1 = "work:withdraw"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  if A1_2 <= 0 then
    return
  end
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.getPlayerObject
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = Utils
    L4_2 = L3_2
    L3_2 = L3_2.getPlayerJobInfo
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  if L2_2 and L3_2 then
    L4_2 = L3_2.isBoss
    if L4_2 then
      goto lbl_22
    end
  end
  do return end
  ::lbl_22::
  L4_2 = Utils
  L5_2 = L4_2
  L4_2 = L4_2.getSocietyBalance
  L6_2 = L3_2.name
  L4_2 = L4_2(L5_2, L6_2)
  if A1_2 > L4_2 then
    return
  end
  L5_2 = L4_2 - A1_2
  L6_2 = Utils
  L7_2 = L6_2
  L6_2 = L6_2.withdrawSocietyMoney
  L8_2 = A0_2
  L9_2 = L3_2.name
  L10_2 = A1_2
  L6_2(L7_2, L8_2, L9_2, L10_2)
  L6_2 = Utils
  L7_2 = L6_2
  L6_2 = L6_2.addAccountMoney
  L8_2 = "bank"
  L9_2 = A1_2
  L10_2 = L2_2
  L6_2(L7_2, L8_2, L9_2, L10_2)
  L6_2 = L5_2 or L6_2
  if not (L5_2 >= 0) or not L5_2 then
    L6_2 = 0
  end
  return L6_2
end
L1_1(L2_1, L3_1)
L1_1 = RegisterServerCallback
L2_1 = "work:deposit"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  if A1_2 <= 0 then
    return
  end
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.getPlayerObject
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = Utils
    L4_2 = L3_2
    L3_2 = L3_2.getPlayerJobInfo
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  if L2_2 and L3_2 then
    L4_2 = L3_2.isBoss
    if L4_2 then
      goto lbl_22
    end
  end
  do return end
  ::lbl_22::
  L4_2 = Utils
  L5_2 = L4_2
  L4_2 = L4_2.getAccountMoney
  L6_2 = "bank"
  L7_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = Utils
  L6_2 = L5_2
  L5_2 = L5_2.getSocietyBalance
  L7_2 = L3_2.name
  L5_2 = L5_2(L6_2, L7_2)
  if A1_2 > L4_2 then
    return
  end
  L6_2 = L5_2 + A1_2
  L7_2 = Utils
  L8_2 = L7_2
  L7_2 = L7_2.depositSocietyMoney
  L9_2 = A0_2
  L10_2 = L3_2.name
  L11_2 = A1_2
  L7_2(L8_2, L9_2, L10_2, L11_2)
  L7_2 = Utils
  L8_2 = L7_2
  L7_2 = L7_2.removeAccountMoney
  L9_2 = "bank"
  L10_2 = A1_2
  L11_2 = L2_2
  L7_2(L8_2, L9_2, L10_2, L11_2)
  return L6_2
end
L1_1(L2_1, L3_1)
L1_1 = RegisterServerCallback
L2_1 = "work:abandonJob"
function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = Utils
  L2_2 = L1_2
  L1_2 = L1_2.getPlayerObject
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    return
  end
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.setJob
  L4_2 = L1_2
  L5_2 = Config
  L5_2 = L5_2.Work
  L5_2 = L5_2.UnemployedJobName
  L6_2 = 0
  L2_2(L3_2, L4_2, L5_2, L6_2)
end
L1_1(L2_1, L3_1)
L1_1 = RegisterServerCallback
L2_1 = "work:promoteMember"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.getPlayerObject
  L4_2 = A1_2.targetSrc
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = Utils
  L4_2 = L3_2
  L3_2 = L3_2.getPlayerJobInfo
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L4_2 = Utils
  L5_2 = L4_2
  L4_2 = L4_2.setJob
  L6_2 = L2_2
  L7_2 = L3_2.name
  L8_2 = A1_2.grade
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = notifyDI
  L5_2 = A1_2.targetSrc
  L6_2 = {}
  L7_2 = Locales
  L7_2 = L7_2.promoted
  L6_2.title = L7_2
  L7_2 = Locales
  L7_2 = L7_2.you_got_promoted
  L6_2.text = L7_2
  L6_2.duration = 5000
  L6_2.app = "work"
  L4_2(L5_2, L6_2)
end
L1_1(L2_1, L3_1)
L1_1 = RegisterServerCallback
L2_1 = "work:fireMember"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = okDebug
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.getPlayerObject
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = Utils
  L4_2 = L3_2
  L3_2 = L3_2.fireEmployee
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = notifyDI
  L4_2 = A1_2
  L5_2 = {}
  L6_2 = Locales
  L6_2 = L6_2.fired
  L5_2.title = L6_2
  L6_2 = Locales
  L6_2 = L6_2.you_got_fired
  L5_2.text = L6_2
  L5_2.duration = 5000
  L5_2.app = "work"
  L3_2(L4_2, L5_2)
end
L1_1(L2_1, L3_1)
L1_1 = RegisterServerCallback
L2_1 = "work:getSocietyInvoices"
function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = Utils
  L2_2 = L1_2
  L1_2 = L1_2.getPlayerObject
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = Utils
    L3_2 = L2_2
    L2_2 = L2_2.getPlayerJobInfo
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
  end
  if not L2_2 then
    return
  end
  L3_2 = Utils
  L4_2 = L3_2
  L3_2 = L3_2.getSocietyName
  L5_2 = L2_2.name
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = GetResourceState
  L5_2 = "okokBilling"
  L4_2 = L4_2(L5_2)
  if "started" ~= L4_2 then
    L4_2 = {}
    return L4_2
  end
  L4_2 = MySQL
  L4_2 = L4_2.rawExecute
  L4_2 = L4_2.await
  L5_2 = "SELECT * FROM okokbilling WHERE society = ? ORDER BY id DESC"
  L6_2 = {}
  L7_2 = L3_2
  L6_2[1] = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  return L4_2
end
L1_1(L2_1, L3_1)
L1_1 = RegisterServerCallback
L2_1 = "work:cancelInvoice"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = MySQL
  L2_2 = L2_2.prepare
  L2_2 = L2_2.await
  L3_2 = "SELECT * FROM okokbilling WHERE id = ? LIMIT 1"
  L4_2 = {}
  L5_2 = A1_2
  L4_2[1] = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = Utils
  L4_2 = L3_2
  L3_2 = L3_2.getPlayerObject
  L5_2 = A0_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2 or L4_2
  if L3_2 then
    L4_2 = Utils
    L5_2 = L4_2
    L4_2 = L4_2.getPlayerJobInfo
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
  end
  if L4_2 then
    L5_2 = L4_2.isBoss
    if L5_2 then
      L5_2 = Utils
      L6_2 = L5_2
      L5_2 = L5_2.getSocietyName
      L7_2 = L4_2.name
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = L2_2.society
      if L5_2 == L6_2 then
        goto lbl_36
      end
    end
  end
  do return end
  ::lbl_36::
  L5_2 = MySQL
  L5_2 = L5_2.prepare
  L5_2 = L5_2.await
  L6_2 = "DELETE FROM okokbilling WHERE id = ?"
  L7_2 = {}
  L8_2 = A1_2
  L7_2[1] = L8_2
  L5_2(L6_2, L7_2)
  L5_2 = true
  return L5_2
end
L1_1(L2_1, L3_1)
L1_1 = RegisterServerCallback
L2_1 = "work:getJobsAvailable"
function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = Utils
  L2_2 = L1_2
  L1_2 = L1_2.getJobList
  return L1_2(L2_2)
end
L1_1(L2_1, L3_1)
L1_1 = [[
SELECT e.id, e.subject, e.body, e.sender, e.recipients, e.created_at, e.actions, er.read
FROM okp_email_emails e
JOIN okp_email_recipients er ON e.id = er.email_id
WHERE er.recipient_email = ?  ORDER BY e.created_at DESC]]
L2_1 = "SELECT * FROM okp_email_emails WHERE sender = ? ORDER BY created_at DESC"
L3_1 = RegisterServerCallback
L4_1 = "work:getJobInbox"
function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.getPlayerObject
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = Utils
    L4_2 = L3_2
    L3_2 = L3_2.getPlayerJobInfo
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  if not L3_2 then
    return
  end
  L4_2 = Config
  L4_2 = L4_2.Work
  L4_2 = L4_2.jobEmails
  L4_2 = L4_2.list
  L5_2 = L3_2.name
  L4_2 = L4_2[L5_2]
  if not L4_2 then
    return
  end
  L4_2 = Config
  L4_2 = L4_2.Work
  L4_2 = L4_2.jobEmails
  L4_2 = L4_2.list
  L5_2 = L3_2.name
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.minimumGrade
  L5_2 = L3_2.grade
  if L4_2 > L5_2 then
    return
  end
  L4_2 = MySQL
  L4_2 = L4_2.query
  L4_2 = L4_2.await
  L5_2 = A1_2.filter
  if "received" == L5_2 then
    L5_2 = L1_1
    if L5_2 then
      goto lbl_44
    end
  end
  L5_2 = L2_1
  ::lbl_44::
  L6_2 = {}
  L7_2 = Config
  L7_2 = L7_2.Work
  L7_2 = L7_2.jobEmails
  L7_2 = L7_2.list
  L8_2 = L3_2.name
  L7_2 = L7_2[L8_2]
  L7_2 = L7_2.address
  L6_2[1] = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
  for L9_2, L10_2 in L5_2, L6_2, L7_2, L8_2 do
    L11_2 = json
    L11_2 = L11_2.decode
    L12_2 = L10_2.recipients
    L11_2 = L11_2(L12_2)
    L10_2.recipients = L11_2
    L11_2 = json
    L11_2 = L11_2.decode
    L12_2 = L10_2.actions
    L11_2 = L11_2(L12_2)
    L10_2.actions = L11_2
    L11_2 = A1_2.filter
    if "sent" == L11_2 then
      L10_2.read = 1
    end
  end
  L5_2 = {}
  L6_2 = Config
  L6_2 = L6_2.Work
  L6_2 = L6_2.jobEmails
  L6_2 = L6_2.list
  L7_2 = L3_2.name
  L6_2 = L6_2[L7_2]
  L6_2 = L6_2.address
  L5_2.address = L6_2
  L5_2.emails = L4_2
  return L5_2
end
L3_1(L4_1, L5_1)
L3_1 = RegisterNetEventOK
L4_1 = "work:sendEmail"
function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = Utils
  L2_2 = L1_2
  L1_2 = L1_2.getPlayerObject
  L3_2 = source
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = Utils
    L3_2 = L2_2
    L2_2 = L2_2.getPlayerJobInfo
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
  end
  if not L2_2 then
    return
  end
  L3_2 = Config
  L3_2 = L3_2.Work
  L3_2 = L3_2.jobEmails
  L3_2 = L3_2.list
  L4_2 = L2_2.name
  L3_2 = L3_2[L4_2]
  if not L3_2 then
    return
  end
  L3_2 = Config
  L3_2 = L3_2.Work
  L3_2 = L3_2.jobEmails
  L3_2 = L3_2.list
  L4_2 = L2_2.name
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.minimumGrade
  L4_2 = L2_2.grade
  if L3_2 > L4_2 then
    return
  end
  L3_2 = sendEmail
  L4_2 = {}
  L5_2 = Config
  L5_2 = L5_2.Work
  L5_2 = L5_2.jobEmails
  L5_2 = L5_2.list
  L6_2 = L2_2.name
  L5_2 = L5_2[L6_2]
  L5_2 = L5_2.address
  L4_2.sender = L5_2
  L5_2 = A0_2.recipients
  L4_2.recipients = L5_2
  L5_2 = A0_2.subject
  L4_2.subject = L5_2
  L5_2 = A0_2.body
  L4_2.body = L5_2
  L5_2 = {}
  L4_2.actions = L5_2
  L3_2(L4_2)
end
L3_1(L4_1, L5_1)
L3_1 = RegisterNetEventOK
L4_1 = "work:readEmail"
function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = Utils
  L2_2 = L1_2
  L1_2 = L1_2.getPlayerObject
  L3_2 = source
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = Utils
    L3_2 = L2_2
    L2_2 = L2_2.getPlayerJobInfo
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
  end
  if not L2_2 then
    return
  end
  L3_2 = Config
  L3_2 = L3_2.Work
  L3_2 = L3_2.jobEmails
  L3_2 = L3_2.list
  L4_2 = L2_2.name
  L3_2 = L3_2[L4_2]
  if not L3_2 then
    return
  end
  L3_2 = Config
  L3_2 = L3_2.Work
  L3_2 = L3_2.jobEmails
  L3_2 = L3_2.list
  L4_2 = L2_2.name
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.minimumGrade
  L4_2 = L2_2.grade
  if L3_2 > L4_2 then
    return
  end
  L3_2 = MySQL
  L3_2 = L3_2.prepare
  L3_2 = L3_2.await
  L4_2 = "UPDATE okp_email_recipients SET `read` = 1 WHERE email_id = ? AND recipient_email = ?"
  L5_2 = {}
  L6_2 = A0_2
  L7_2 = Config
  L7_2 = L7_2.Work
  L7_2 = L7_2.jobEmails
  L7_2 = L7_2.list
  L8_2 = L2_2.name
  L7_2 = L7_2[L8_2]
  L7_2 = L7_2.address
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L3_2(L4_2, L5_2)
end
L3_1(L4_1, L5_1)
L3_1 = RegisterNetEventOK
L4_1 = "work:deleteEmail"
function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = Utils
  L2_2 = L1_2
  L1_2 = L1_2.getPlayerObject
  L3_2 = source
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = Utils
    L3_2 = L2_2
    L2_2 = L2_2.getPlayerJobInfo
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
  end
  if not L2_2 then
    return
  end
  L3_2 = Config
  L3_2 = L3_2.Work
  L3_2 = L3_2.jobEmails
  L3_2 = L3_2.list
  L4_2 = L2_2.name
  L3_2 = L3_2[L4_2]
  if not L3_2 then
    return
  end
  L3_2 = Config
  L3_2 = L3_2.Work
  L3_2 = L3_2.jobEmails
  L3_2 = L3_2.list
  L4_2 = L2_2.name
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.minimumGrade
  L4_2 = L2_2.grade
  if L3_2 > L4_2 then
    return
  end
  L3_2 = MySQL
  L3_2 = L3_2.prepare
  L4_2 = "DELETE FROM okp_email_recipients WHERE email_id = ? AND recipient_email = ?"
  L5_2 = {}
  L6_2 = A0_2
  L7_2 = Config
  L7_2 = L7_2.Work
  L7_2 = L7_2.jobEmails
  L7_2 = L7_2.list
  L8_2 = L2_2.name
  L7_2 = L7_2[L8_2]
  L7_2 = L7_2.address
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L3_2(L4_2, L5_2)
end
L3_1(L4_1, L5_1)
L3_1 = setmetatable
L4_1 = {}
L5_1 = {}
function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = rawset
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = {}
  L5_2.job_name = A1_2
  L6_2 = {}
  L5_2.participants = L6_2
  L6_2 = {}
  L5_2.messages = L6_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2[A1_2]
  return L2_2
end
L5_1.__index = L6_1
L3_1 = L3_1(L4_1, L5_1)
L4_1 = {}
function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = string
  L1_2 = L1_2.format
  L2_2 = "work_chat:%s"
  L3_2 = A0_2
  return L1_2(L2_2, L3_2)
end
function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L5_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = GetResourceKvpString
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = json
    L3_2 = L3_2.decode
    L4_2 = L2_2
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = {}
    end
    L4_2 = os
    L4_2 = L4_2.time
    L4_2 = L4_2()
    L4_2 = L4_2 * 1000
    L5_2 = Config
    L5_2 = L5_2.Work
    L5_2 = L5_2.messageHistoryMaxDays
    if not L5_2 then
      L5_2 = 7
    end
    L5_2 = L5_2 * 24
    L5_2 = L5_2 * 60
    L5_2 = L5_2 * 60
    L5_2 = L5_2 * 1000
    L5_2 = L4_2 - L5_2
    L6_2 = {}
    L7_2 = ipairs
    L8_2 = L3_2
    L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
    for L11_2, L12_2 in L7_2, L8_2, L9_2, L10_2 do
      L13_2 = L12_2.timestamp
      if L13_2 then
        L13_2 = L12_2.timestamp
        if L5_2 < L13_2 then
          L13_2 = #L6_2
          L13_2 = L13_2 + 1
          L6_2[L13_2] = L12_2
        end
      end
    end
    L7_2 = L3_1
    L7_2 = L7_2[A0_2]
    L7_2.messages = L6_2
    L7_2 = #L6_2
    L8_2 = #L3_2
    if L7_2 ~= L8_2 then
      L7_2 = SetResourceKvp
      L8_2 = L1_2
      L9_2 = json
      L9_2 = L9_2.encode
      L10_2 = L6_2
      L9_2, L10_2, L11_2, L12_2, L13_2 = L9_2(L10_2)
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    end
  end
end
function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L5_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = SetResourceKvp
  L3_2 = L1_2
  L4_2 = json
  L4_2 = L4_2.encode
  L5_2 = L3_1
  L5_2 = L5_2[A0_2]
  L5_2 = L5_2.messages
  L4_2, L5_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2)
end
function L8_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2
  L5_2 = L4_1
  L5_2 = L5_2[A0_2]
  L6_2 = {}
  L6_2.charId = A1_2
  L6_2.name = A2_2
  L6_2.avatar = L5_2
  L6_2.text = A3_2
  L6_2.gps = A4_2
  L7_2 = os
  L7_2 = L7_2.time
  L7_2 = L7_2()
  L7_2 = L7_2 * 1000
  L6_2.timestamp = L7_2
  return L6_2
end
L9_1 = RegisterServerCallback
L10_1 = "work:getMessages"
function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = Utils
  L2_2 = L1_2
  L1_2 = L1_2.getPlayerObject
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = Utils
    L3_2 = L2_2
    L2_2 = L2_2.getPlayerJobName
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
  end
  if not L2_2 then
    return
  end
  L3_2 = L6_1
  L4_2 = L2_2
  L3_2(L4_2)
  L3_2 = L3_1
  L3_2 = L3_2[L2_2]
  L3_2 = L3_2.participants
  L3_2[A0_2] = true
  L3_2 = Phones
  L4_2 = L3_2
  L3_2 = L3_2.getEquippedImei
  L5_2 = A0_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2 or L4_2
  if L3_2 then
    L4_2 = Phones
    L5_2 = L4_2
    L4_2 = L4_2.getPhoneData
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
  end
  if not L4_2 then
    return
  end
  L5_2 = L4_1
  L6_2 = L4_2.avatar
  L5_2[A0_2] = L6_2
  L5_2 = L3_1
  L5_2 = L5_2[L2_2]
  L5_2 = L5_2.messages
  return L5_2
end
L9_1(L10_1, L11_1)
L9_1 = RegisterNetEventOK
L10_1 = "work:leaveChat"
function L11_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2
  L0_2 = tonumber
  L1_2 = source
  L0_2 = L0_2(L1_2)
  L1_2 = Utils
  L2_2 = L1_2
  L1_2 = L1_2.getPlayerObject
  L3_2 = L0_2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = Utils
    L3_2 = L2_2
    L2_2 = L2_2.getPlayerJobName
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
  end
  if not L2_2 then
    return
  end
  L3_2 = L3_1
  L3_2 = L3_2[L2_2]
  L3_2 = L3_2.participants
  L3_2[L0_2] = nil
end
L9_1(L10_1, L11_1)
L9_1 = RegisterNetEventOK
L10_1 = "work:sendMessage"
function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = tonumber
  L2_2 = source
  L1_2 = L1_2(L2_2)
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.getPlayerObject
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = Utils
    L4_2 = L3_2
    L3_2 = L3_2.getCharacterId
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  L4_2 = L2_2 or L4_2
  if L2_2 then
    L4_2 = Utils
    L5_2 = L4_2
    L4_2 = L4_2.getPlayerJobName
    L6_2 = L2_2
    L4_2 = L4_2(L5_2, L6_2)
  end
  L5_2 = L2_2 or L5_2
  if L2_2 then
    L5_2 = Utils
    L6_2 = L5_2
    L5_2 = L5_2.getCharacterName
    L7_2 = L2_2
    L5_2 = L5_2(L6_2, L7_2)
  end
  if not (L3_2 and L4_2) or not L5_2 then
    return
  end
  L6_2 = L6_1
  L7_2 = L4_2
  L6_2(L7_2)
  L6_2 = L8_1
  L7_2 = L1_2
  L8_2 = L3_2
  L9_2 = L5_2
  L10_2 = A0_2.text
  L11_2 = A0_2.gps
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  L7_2 = L3_1
  L7_2 = L7_2[L4_2]
  L7_2 = L7_2.messages
  L8_2 = L3_1
  L8_2 = L8_2[L4_2]
  L8_2 = L8_2.messages
  L8_2 = #L8_2
  L8_2 = L8_2 + 1
  L7_2[L8_2] = L6_2
  L7_2 = L7_1
  L8_2 = L4_2
  L7_2(L8_2)
  L7_2 = pairs
  L8_2 = L3_1
  L8_2 = L8_2[L4_2]
  L8_2 = L8_2.participants
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
  for L11_2 in L7_2, L8_2, L9_2, L10_2 do
    if L11_2 ~= L1_2 then
      L12_2 = L0_1
      L13_2 = "work:receiveMessage"
      L14_2 = L11_2
      L15_2 = L6_2
      L12_2(L13_2, L14_2, L15_2)
    end
  end
end
L9_1(L10_1, L11_1)
L9_1 = RegisterServerCallback
L10_1 = "work:getNews"
function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = Utils
  L2_2 = L1_2
  L1_2 = L1_2.getPlayerObject
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = Utils
    L3_2 = L2_2
    L2_2 = L2_2.getPlayerJobName
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
  end
  if not L2_2 then
    return
  end
  L3_2 = MySQL
  L3_2 = L3_2.query
  L3_2 = L3_2.await
  L4_2 = "SELECT id, author, title, featured, content, created_at FROM okp_work_news WHERE job_name = ? ORDER BY id DESC"
  L5_2 = {}
  L6_2 = L2_2
  L5_2[1] = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  return L3_2
end
L9_1(L10_1, L11_1)
L9_1 = RegisterServerCallback
L10_1 = "work:updatePostFeatured"
function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.getPlayerObject
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = Utils
    L4_2 = L3_2
    L3_2 = L3_2.getPlayerJobInfo
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  if not L3_2 then
    return
  end
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = "UPDATE okp_work_news SET featured = ? WHERE id = ? AND job_name = ?"
  L6_2 = {}
  L7_2 = A1_2.featured
  if L7_2 then
    L7_2 = 1
    if L7_2 then
      goto lbl_27
    end
  end
  L7_2 = 0
  ::lbl_27::
  L8_2 = A1_2.id
  L9_2 = L3_2.name
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L4_2(L5_2, L6_2)
end
L9_1(L10_1, L11_1)
L9_1 = RegisterServerCallback
L10_1 = "work:createArticle"
function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.getPlayerObject
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = Utils
    L4_2 = L3_2
    L3_2 = L3_2.getPlayerJobInfo
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  if L2_2 and L3_2 then
    L4_2 = L3_2.isBoss
    if L4_2 then
      goto lbl_19
    end
  end
  do return end
  ::lbl_19::
  L4_2 = Utils
  L5_2 = L4_2
  L4_2 = L4_2.getCharacterName
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = GetPlayerIdentifierByType
  L6_2 = tostring
  L7_2 = A0_2
  L6_2 = L6_2(L7_2)
  L7_2 = "license"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = MySQL
  L6_2 = L6_2.prepare
  L6_2 = L6_2.await
  L7_2 = "INSERT INTO okp_work_news (job_name, author, creator_license, title, content, featured) VALUES (?, ?, ?,?,?,?)"
  L8_2 = {}
  L9_2 = L3_2.name
  L10_2 = L4_2
  L11_2 = L5_2
  L12_2 = A1_2.title
  L13_2 = A1_2.content
  L14_2 = A1_2.featured
  if L14_2 then
    L14_2 = 1
    if L14_2 then
      goto lbl_47
    end
  end
  L14_2 = 0
  ::lbl_47::
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L8_2[3] = L11_2
  L8_2[4] = L12_2
  L8_2[5] = L13_2
  L8_2[6] = L14_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    return
  end
  L7_2 = Utils
  L8_2 = L7_2
  L7_2 = L7_2.jobSpecificCallback
  L9_2 = L3_2.name
  function L10_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L1_3 = A0_2
    if A0_3 == L1_3 then
      return
    end
    L1_3 = Phones
    L2_3 = L1_3
    L1_3 = L1_3.getPhoneNumber
    L3_3 = A0_3
    L1_3 = L1_3(L2_3, L3_3)
    if L1_3 then
      L2_3 = Phones
      L3_3 = L2_3
      L2_3 = L2_3.pushNotify
      L4_3 = L1_3
      L5_3 = {}
      L6_3 = Locales
      L6_3 = L6_3.new_article
      L5_3.title = L6_3
      L6_3 = A1_2.title
      L5_3.text = L6_3
      L5_3.app = "work"
      L6_3 = A1_2.title
      L5_3.message = L6_3
      L2_3(L3_3, L4_3, L5_3)
    end
  end
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = {}
  L7_2.id = L6_2
  L8_2 = A1_2.title
  L7_2.title = L8_2
  L8_2 = A1_2.content
  L7_2.content = L8_2
  L8_2 = A1_2.featured
  if L8_2 then
    L8_2 = 1
    if L8_2 then
      goto lbl_71
    end
  end
  L8_2 = 0
  ::lbl_71::
  L7_2.featured = L8_2
  L8_2 = os
  L8_2 = L8_2.time
  L8_2 = L8_2()
  L8_2 = L8_2 * 1000
  L7_2.created_at = L8_2
  return L7_2
end
L9_1(L10_1, L11_1)
L9_1 = RegisterNetEventOK
L10_1 = "work:deleteArticle"
function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = tonumber
  L2_2 = source
  L1_2 = L1_2(L2_2)
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.getPlayerObject
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = Utils
    L4_2 = L3_2
    L3_2 = L3_2.getPlayerJobInfo
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  if L2_2 and L3_2 then
    L4_2 = L3_2.isBoss
    if L4_2 then
      goto lbl_22
    end
  end
  do return end
  ::lbl_22::
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = "DELETE FROM okp_work_news WHERE id = ? AND job_name = ?"
  L6_2 = {}
  L7_2 = A0_2
  L8_2 = L3_2.name
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2(L5_2, L6_2)
end
L9_1(L10_1, L11_1)
L9_1 = RegisterNetEventOK
L10_1 = "work:toggleArticleFeatured"
function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = tonumber
  L2_2 = source
  L1_2 = L1_2(L2_2)
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.getPlayerObject
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = Utils
    L4_2 = L3_2
    L3_2 = L3_2.getPlayerJobInfo
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  if L2_2 and L3_2 then
    L4_2 = L3_2.isBoss
    if L4_2 then
      goto lbl_22
    end
  end
  do return end
  ::lbl_22::
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = "UPDATE okp_work_news SET featured = ? WHERE id = ? and job_name = ?"
  L6_2 = {}
  L7_2 = A0_2.featured
  if L7_2 then
    L7_2 = 1
    if L7_2 then
      goto lbl_35
    end
  end
  L7_2 = 0
  ::lbl_35::
  L8_2 = A0_2.id
  L9_2 = L3_2.name
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L4_2(L5_2, L6_2)
end
L9_1(L10_1, L11_1)
L9_1 = RegisterServerCallback
L10_1 = "work:getJobApplications"
function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = Utils
  L2_2 = L1_2
  L1_2 = L1_2.getPlayerObject
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = Utils
    L3_2 = L2_2
    L2_2 = L2_2.getPlayerJobInfo
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
  end
  if L2_2 then
    L3_2 = L2_2.isBoss
    if L3_2 then
      goto lbl_17
    end
  end
  do return end
  ::lbl_17::
  L3_2 = MySQL
  L3_2 = L3_2.query
  L3_2 = L3_2.await
  L4_2 = "SELECT id, status, author, author_phone_number, content, created_at FROM okp_work_job_applications WHERE job = ? ORDER BY id DESC"
  L5_2 = {}
  L6_2 = L2_2.name
  L5_2[1] = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  return L3_2
end
L9_1(L10_1, L11_1)
L9_1 = RegisterServerCallback
L10_1 = "work:sendJobApplication"
function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.getPlayerObject
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = Utils
    L4_2 = L3_2
    L3_2 = L3_2.getCharacterId
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  L4_2 = L2_2 or L4_2
  if L2_2 then
    L4_2 = Utils
    L5_2 = L4_2
    L4_2 = L4_2.getCharacterName
    L6_2 = L2_2
    L4_2 = L4_2(L5_2, L6_2)
  end
  L5_2 = Phones
  L6_2 = L5_2
  L5_2 = L5_2.getPhoneNumber
  L7_2 = A0_2
  L5_2 = L5_2(L6_2, L7_2)
  if not (L3_2 and L4_2) or not L5_2 then
    return
  end
  L6_2 = MySQL
  L6_2 = L6_2.scalar
  L6_2 = L6_2.await
  L7_2 = "SELECT 1 FROM okp_work_job_applications WHERE author_char_id = ? AND status = 'pending'"
  L8_2 = {}
  L9_2 = L3_2
  L8_2[1] = L9_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = false
    return L7_2
  end
  L7_2 = MySQL
  L7_2 = L7_2.insert
  L7_2 = L7_2.await
  L8_2 = "INSERT INTO okp_work_job_applications (job, author, author_char_id, author_phone_number, content) VALUES (?,?,?,?,?)"
  L9_2 = {}
  L10_2 = A1_2.job
  L11_2 = L4_2
  L12_2 = L3_2
  L13_2 = L5_2
  L14_2 = A1_2.content
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L9_2[3] = L12_2
  L9_2[4] = L13_2
  L9_2[5] = L14_2
  L7_2(L8_2, L9_2)
  L7_2 = CreateThread
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = Utils
    L1_3 = L0_3
    L0_3 = L0_3.jobSpecificCallback
    L2_3 = A1_2.job
    function L3_3(A0_4, A1_4)
      local L2_4, L3_4, L4_4, L5_4, L6_4, L7_4, L8_4
      L2_4 = Utils
      L3_4 = L2_4
      L2_4 = L2_4.getPlayerJobInfo
      L4_4 = A1_4
      L2_4 = L2_4(L3_4, L4_4)
      if L2_4 then
        L3_4 = L2_4.isBoss
        if L3_4 then
          goto lbl_11
        end
      end
      do return end
      ::lbl_11::
      L3_4 = Phones
      L4_4 = L3_4
      L3_4 = L3_4.getPhoneNumber
      L5_4 = A0_4
      L3_4 = L3_4(L4_4, L5_4)
      if L3_4 then
        L4_4 = Phones
        L5_4 = L4_4
        L4_4 = L4_4.pushNotify
        L6_4 = L3_4
        L7_4 = {}
        L8_4 = Locales
        L8_4 = L8_4.job_application
        L7_4.title = L8_4
        L8_4 = Locales
        L8_4 = L8_4.new_job_application
        L7_4.text = L8_4
        L7_4.app = "work"
        L8_4 = L4_2
        L7_4.message = L8_4
        L4_4(L5_4, L6_4, L7_4)
      end
    end
    L0_3(L1_3, L2_3, L3_3)
  end
  L7_2(L8_2)
  L7_2 = true
  return L7_2
end
L9_1(L10_1, L11_1)
L9_1 = RegisterNetEventOK
L10_1 = "work:updateJobApplication"
function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = tonumber
  L2_2 = source
  L1_2 = L1_2(L2_2)
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.getPlayerObject
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = Utils
    L4_2 = L3_2
    L3_2 = L3_2.getPlayerJobInfo
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  if L3_2 then
    L4_2 = L3_2.isBoss
    if L4_2 then
      goto lbl_20
    end
  end
  do return end
  ::lbl_20::
  L4_2 = MySQL
  L4_2 = L4_2.update
  L4_2 = L4_2.await
  L5_2 = "UPDATE okp_work_job_applications SET status = ? WHERE id = ? AND job = ?"
  L6_2 = {}
  L7_2 = A0_2.newStatus
  L8_2 = A0_2.id
  L9_2 = L3_2.name
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.newStatus
  if "approved" == L4_2 then
    L4_2 = MySQL
    L4_2 = L4_2.prepare
    L4_2 = L4_2.await
    L5_2 = "SELECT author_char_id FROM okp_work_job_applications WHERE id = ? LIMIT 1"
    L6_2 = {}
    L7_2 = A0_2.id
    L6_2[1] = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L4_2 or L5_2
    if L4_2 then
      L5_2 = Utils
      L6_2 = L5_2
      L5_2 = L5_2.getPlayerObjectFromCharIdentifier
      L7_2 = L4_2
      L5_2 = L5_2(L6_2, L7_2)
    end
    if L5_2 then
      L6_2 = Utils
      L7_2 = L6_2
      L6_2 = L6_2.setJob
      L8_2 = L5_2
      L9_2 = L3_2.name
      L10_2 = 0
      L6_2(L7_2, L8_2, L9_2, L10_2)
      L6_2 = Utils
      L7_2 = L6_2
      L6_2 = L6_2.getPlayerSource
      L8_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 then
        L7_2 = L0_1
        L8_2 = "work:jobUpdated"
        L9_2 = L6_2
        L7_2(L8_2, L9_2)
      end
    elseif L4_2 then
      L6_2 = Utils
      L7_2 = L6_2
      L6_2 = L6_2.setJobViaSQL
      L8_2 = L4_2
      L9_2 = L3_2.name
      L10_2 = 0
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
  end
  L4_2 = Phones
  L5_2 = L4_2
  L4_2 = L4_2.pushNotify
  L6_2 = A0_2.phone_number
  L7_2 = {}
  L8_2 = Locales
  L8_2 = L8_2.job_application
  L9_2 = "- "
  L10_2 = L3_2.label
  L8_2 = L8_2 .. L9_2 .. L10_2
  L7_2.title = L8_2
  L8_2 = Locales
  L9_2 = A0_2.newStatus
  L8_2 = L8_2[L9_2]
  L7_2.message = L8_2
  L7_2.app = "work"
  L7_2.type = "normal"
  L4_2(L5_2, L6_2, L7_2)
end
L9_1(L10_1, L11_1)
L9_1 = AddEventHandler
L10_1 = "onResourceStart"
function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = GetCurrentResourceName
  L1_2 = L1_2()
  if A0_2 ~= L1_2 then
    return
  end
  L1_2 = MySQL
  L1_2 = L1_2.query
  L1_2 = L1_2.await
  L2_2 = "SELECT * FROM okp_work_job_applications WHERE status = 'pending'"
  L1_2 = L1_2(L2_2)
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = MySQL
    L8_2 = L8_2.update
    L8_2 = L8_2.await
    L9_2 = "UPDATE okp_work_job_applications SET status = 'approved' WHERE id = ?"
    L10_2 = {}
    L11_2 = L7_2.id
    L10_2[1] = L11_2
    L8_2(L9_2, L10_2)
  end
end
L9_1(L10_1, L11_1)
L9_1 = AddEventHandler
L10_1 = "onPlayerDropped"
function L11_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L0_2 = tonumber
  L1_2 = source
  L0_2 = L0_2(L1_2)
  L1_2 = L4_1
  L1_2[L0_2] = nil
  L1_2 = pairs
  L2_2 = L3_1
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = L6_2.participants
    L7_2[L0_2] = nil
  end
end
L9_1(L10_1, L11_1)
L9_1 = MySQL
L9_1 = L9_1.ready
function L10_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L0_2 = Config
  L0_2 = L0_2.Work
  L0_2 = L0_2.jobEmails
  L0_2 = L0_2.auto_create
  if not L0_2 then
    return
  end
  L0_2 = {}
  L1_2 = pairs
  L2_2 = Config
  L2_2 = L2_2.Work
  L2_2 = L2_2.jobEmails
  L2_2 = L2_2.list
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = MySQL
    L7_2 = L7_2.prepare
    L8_2 = "SELECT 1 FROM okp_email_accounts WHERE address = ? LIMIT 1"
    L9_2 = {}
    L10_2 = L6_2.address
    L9_2[1] = L10_2
    function L10_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
      if A0_3 then
        return
      end
      L1_3 = string
      L1_3 = L1_3.format
      L2_3 = "SYSTEM_CREATED_AT_%s"
      L3_3 = os
      L3_3 = L3_3.time
      L3_3 = L3_3()
      L3_3 = L3_3 * 1000
      L1_3 = L1_3(L2_3, L3_3)
      L2_3 = MySQL
      L2_3 = L2_3.insert
      L3_3 = "INSERT INTO okp_email_accounts (address, password) VALUES (?,?)"
      L4_3 = {}
      L5_3 = L6_2.address
      L6_3 = L1_3
      L4_3[1] = L5_3
      L4_3[2] = L6_3
      L2_3(L3_3, L4_3)
      L2_3 = L0_2
      L2_3 = #L2_3
      L3_3 = L2_3 + 1
      L2_3 = L0_2
      L4_3 = L6_2.address
      L2_3[L3_3] = L4_3
    end
    L7_2(L8_2, L9_2, L10_2)
  end
end
L9_1(L10_1)
