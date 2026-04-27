local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = {}
function L1_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.match
  L3_2 = "([^:]+):([^:]+)"
  L1_2, L2_2 = L1_2(L2_2, L3_2)
  if not L1_2 or not L2_2 then
    return
  end
  L3_2 = exports
  L3_2 = L3_2[L1_2]
  L3_2 = L3_2[L2_2]
  L4_2 = ...
  L3_2(L4_2)
end
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = GetResourceKvpString
  L2_2 = "okokPhone:charId:email"
  L3_2 = L2_2
  L2_2 = L2_2.format
  L4_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  if not L1_2 then
    return
  end
  return L1_2
end
function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L0_1
  L3_2 = L3_2[A0_2]
  if not L3_2 then
    L3_2 = L0_1
    L4_2 = {}
    L3_2[A0_2] = L4_2
  end
  L3_2 = ipairs
  L4_2 = L0_1
  L4_2 = L4_2[A0_2]
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    if L8_2 == A1_2 then
      goto lbl_26
    end
  end
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = L0_1
  L4_2 = L4_2[A0_2]
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  ::lbl_26::
  L3_2 = SetResourceKvp
  L4_2 = "okokPhone:charId:email"
  L5_2 = L4_2
  L4_2 = L4_2.format
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L3_2(L4_2, L5_2)
end
cacheEmail = L3_1
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L0_1
  L2_2 = L2_2[A0_2]
  if not L2_2 then
    return
  end
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    if L8_2 == A1_2 then
      L9_2 = table
      L9_2 = L9_2.remove
      L10_2 = L2_2
      L11_2 = L7_2
      L9_2(L10_2, L11_2)
      break
    end
  end
  L3_2 = #L2_2
  if 0 == L3_2 then
    L3_2 = L0_1
    L3_2[A0_2] = nil
  end
end
uncacheEmail = L3_1
L3_1 = AddEventHandler
L4_1 = "okokPhone:Server:PhoneEquipped"
function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = Phones
  L5_2 = L4_2
  L4_2 = L4_2.getEmail
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = uncacheEmail
    L6_2 = L4_2
    L7_2 = A1_2
    L5_2(L6_2, L7_2)
    L5_2 = cacheEmail
    L6_2 = L4_2
    L7_2 = A1_2
    L8_2 = A3_2
    L5_2(L6_2, L7_2, L8_2)
  end
end
L3_1(L4_1, L5_1)
function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = type
  L2_2 = A0_2.actions
  L1_2 = L1_2(L2_2)
  if "table" == L1_2 then
    L1_2 = A0_2.actions
    if L1_2 then
      goto lbl_11
    end
  end
  L1_2 = {}
  ::lbl_11::
  A0_2.actions = L1_2
  L1_2 = MySQL
  L1_2 = L1_2.insert
  L1_2 = L1_2.await
  L2_2 = "INSERT INTO okp_email_emails (sender, recipients, subject, body, actions) VALUES (?,?,?,?,?)"
  L3_2 = {}
  L4_2 = A0_2.sender
  L5_2 = json
  L5_2 = L5_2.encode
  L6_2 = A0_2.recipients
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.subject
  L7_2 = A0_2.body
  L8_2 = json
  L8_2 = L8_2.encode
  L9_2 = A0_2.actions
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L8_2(L9_2)
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L3_2[6] = L9_2
  L3_2[7] = L10_2
  L3_2[8] = L11_2
  L3_2[9] = L12_2
  L3_2[10] = L13_2
  L3_2[11] = L14_2
  L3_2[12] = L15_2
  L3_2[13] = L16_2
  L3_2[14] = L17_2
  L3_2[15] = L18_2
  L3_2[16] = L19_2
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = {}
  L2_2.query = "INSERT INTO okp_email_recipients (email_id, recipient_email) VALUES (?,?)"
  L3_2 = {}
  L2_2.values = L3_2
  L3_2 = {}
  L4_2 = type
  L5_2 = A0_2.recipients
  L4_2 = L4_2(L5_2)
  if "string" == L4_2 then
    L4_2 = {}
    L5_2 = A0_2.recipients
    L4_2[1] = L5_2
    A0_2.recipients = L4_2
  end
  L4_2 = ipairs
  L5_2 = A0_2.recipients
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
  for L8_2, L9_2 in L4_2, L5_2, L6_2, L7_2 do
    if L8_2 > 1 then
      L10_2 = L2_2.query
      L11_2 = ", (?,?)"
      L10_2 = L10_2 .. L11_2
      L2_2.query = L10_2
    end
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L2_2.values
    L12_2 = L1_2
    L10_2(L11_2, L12_2)
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L2_2.values
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
    L10_2 = L0_1
    L10_2 = L10_2[L9_2]
    if L10_2 then
      L11_2 = ipairs
      L12_2 = L10_2
      L11_2, L12_2, L13_2, L14_2 = L11_2(L12_2)
      for L15_2, L16_2 in L11_2, L12_2, L13_2, L14_2 do
        L17_2 = table
        L17_2 = L17_2.insert
        L18_2 = L3_2
        L19_2 = L16_2
        L17_2(L18_2, L19_2)
      end
    end
  end
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = L2_2.query
  L6_2 = L2_2.values
  L4_2(L5_2, L6_2)
  L4_2 = #L3_2
  if L4_2 > 0 then
    L4_2 = CreateThread
    function L5_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
      L0_3 = ipairs
      L1_3 = L3_2
      L0_3, L1_3, L2_3, L3_3 = L0_3(L1_3)
      for L4_3, L5_3 in L0_3, L1_3, L2_3, L3_3 do
        L6_3 = Phones
        L7_3 = L6_3
        L6_3 = L6_3.pushNotifyViaImei
        L8_3 = L5_3
        L9_3 = {}
        L9_3.app = "email"
        L10_3 = Locales
        L10_3 = L10_3.new_mail
        L9_3.title = L10_3
        L10_3 = A0_2.subject
        L9_3.message = L10_3
        L6_3(L7_3, L8_3, L9_3)
      end
    end
    L4_2(L5_2)
  end
  L4_2 = CreateThread
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3
    L0_3 = ipairs
    L1_3 = A0_2.recipients
    L0_3, L1_3, L2_3, L3_3 = L0_3(L1_3)
    for L4_3, L5_3 in L0_3, L1_3, L2_3, L3_3 do
      L6_3 = pairs
      L7_3 = Config
      L7_3 = L7_3.Work
      L7_3 = L7_3.jobEmails
      L7_3 = L7_3.list
      L6_3, L7_3, L8_3, L9_3 = L6_3(L7_3)
      for L10_3, L11_3 in L6_3, L7_3, L8_3, L9_3 do
        L12_3 = L11_3.address
        if L5_3 == L12_3 then
          L12_3 = Utils
          L13_3 = L12_3
          L12_3 = L12_3.jobSpecificCallback
          L14_3 = L10_3
          function L15_3(A0_4, A1_4)
            local L2_4, L3_4, L4_4, L5_4, L6_4, L7_4, L8_4
            L2_4 = Utils
            L3_4 = L2_4
            L2_4 = L2_4.getPlayerJobInfo
            L4_4 = A1_4
            L2_4 = L2_4(L3_4, L4_4)
            if L2_4 then
              L3_4 = L2_4.grade
              L4_4 = L11_3.minimumGrade
              if not (L3_4 < L4_4) then
                goto lbl_12
              end
            end
            do return end
            ::lbl_12::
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
              L7_4.app = "work"
              L8_4 = A0_2.sender
              L7_4.title = L8_4
              L8_4 = A0_2.subject
              L7_4.message = L8_4
              L7_4.duration = 5000
              L4_4(L5_4, L6_4, L7_4)
            end
          end
          L12_3(L13_3, L14_3, L15_3)
          break
        end
      end
    end
  end
  L4_2(L5_2)
  return L1_2
end
sendEmail = L3_1
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = MySQL
  L2_2 = L2_2.query
  L2_2 = L2_2.await
  L3_2 = [[
SELECT e.id, e.subject, e.body, e.sender, e.recipients, e.created_at, e.actions, er.read
      FROM okp_email_emails e
      JOIN okp_email_recipients er ON e.id = er.email_id
      WHERE er.recipient_email = ? OR e.recipients = ? ORDER BY e.created_at DESC]]
  L4_2 = {}
  L5_2 = A0_2
  L6_2 = "[\"%s\"]"
  L7_2 = L6_2
  L6_2 = L6_2.format
  L8_2 = A1_2
  L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2, L8_2)
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L4_2[4] = L8_2
  L4_2[5] = L9_2
  L4_2[6] = L10_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = json
    L9_2 = L9_2.decode
    L10_2 = L8_2.recipients
    L9_2 = L9_2(L10_2)
    L8_2.recipients = L9_2
    L9_2 = json
    L9_2 = L9_2.decode
    L10_2 = L8_2.actions
    L9_2 = L9_2(L10_2)
    L8_2.actions = L9_2
  end
  L3_2 = L2_2 or L3_2
  if not L2_2 then
    L3_2 = false
  end
  return L3_2
end
function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = MySQL
  L1_2 = L1_2.query
  L1_2 = L1_2.await
  L2_2 = "SELECT * FROM okp_email_emails WHERE sender = ? ORDER BY created_at DESC"
  L3_2 = {}
  L4_2 = A0_2
  L3_2[1] = L4_2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = json
    L8_2 = L8_2.decode
    L9_2 = L7_2.recipients
    L8_2 = L8_2(L9_2)
    L7_2.recipients = L8_2
    L8_2 = json
    L8_2 = L8_2.decode
    L9_2 = L7_2.actions
    L8_2 = L8_2(L9_2)
    L7_2.actions = L8_2
  end
  L2_2 = L1_2 or L2_2
  if not L1_2 then
    L2_2 = false
  end
  return L2_2
end
function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.find
  L4_2 = "@"
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = A0_2
    L3_2 = "@"
    L4_2 = Config
    L4_2 = L4_2.Email
    L4_2 = L4_2.email_domain
    L2_2 = L2_2 .. L3_2 .. L4_2
    A0_2 = L2_2
  end
  L2_2 = GetPasswordHash
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = MySQL
  L3_2 = L3_2.insert
  L3_2 = L3_2.await
  L4_2 = "INSERT INTO okp_email_accounts (address, password) VALUES (?,?)"
  L5_2 = {}
  L6_2 = A0_2
  L7_2 = L2_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L3_2(L4_2, L5_2)
end
function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = GetPasswordHash
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = MySQL
  L3_2 = L3_2.prepare
  L3_2 = L3_2.await
  L4_2 = "UPDATE okp_email_accounts SET password = ? WHERE address = ?"
  L5_2 = {}
  L6_2 = L2_2
  L7_2 = A0_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = false ~= L3_2
  return L3_2
end
L7_1 = RegisterServerCallback
L8_1 = "email:checkIfLoggedIn"
function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = Phones
  L2_2 = L1_2
  L1_2 = L1_2.getEquippedImei
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = Phones
    L3_2 = L2_2
    L2_2 = L2_2.getEmail
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
  end
  if L2_2 then
    L3_2 = MySQL
    L3_2 = L3_2.prepare
    L3_2 = L3_2.await
    L4_2 = "SELECT address FROM okp_email_accounts WHERE address = ? LIMIT 1"
    L5_2 = {}
    L6_2 = L2_2
    L5_2[1] = L6_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L4_2 = true
      return L4_2
    end
  end
  L3_2 = false
  return L3_2
end
L7_1(L8_1, L9_1)
L7_1 = RegisterServerCallback
L8_1 = "email:login"
function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.address
  if L2_2 then
    L2_2 = A1_2.password
    if L2_2 then
      goto lbl_9
    end
  end
  L2_2 = false
  do return L2_2 end
  ::lbl_9::
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = MySQL
  L3_2 = L3_2.prepare
  L3_2 = L3_2.await
  L4_2 = "SELECT password FROM okp_email_accounts WHERE address = ? LIMIT 1"
  L5_2 = {}
  L6_2 = A1_2.address
  L5_2[1] = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = notifyDI
    L5_2 = A0_2
    L6_2 = {}
    L6_2.duration = 5000
    L6_2.title = "Invalid"
    L6_2.text = "Invalid login credentials"
    L6_2.app = "email"
    L4_2(L5_2, L6_2)
    L4_2 = false
    return L4_2
  else
    L4_2 = VerifyPasswordHash
    L5_2 = A1_2.password
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      L4_2 = notifyDI
      L5_2 = A0_2
      L6_2 = {}
      L6_2.duration = 5000
      L6_2.title = "Invalid"
      L6_2.text = "Invalid login credentials"
      L6_2.app = "email"
      L4_2(L5_2, L6_2)
      L4_2 = false
      return L4_2
    end
  end
  L4_2 = MySQL
  L4_2 = L4_2.transaction
  L4_2 = L4_2.await
  L5_2 = {}
  L6_2 = {}
  L6_2.query = "UPDATE okokphone_phones SET email = NULL WHERE email = ?"
  L7_2 = {}
  L8_2 = A1_2.address
  L7_2[1] = L8_2
  L6_2.values = L7_2
  L7_2 = {}
  L7_2.query = "UPDATE okokphone_phones set email = ? WHERE imei = ?"
  L8_2 = {}
  L9_2 = A1_2.address
  L10_2 = L2_2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.values = L8_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L6_2 = A1_2.address
    L5_2 = L0_1
    L5_2[L6_2] = L2_2
  end
  return L4_2
end
L7_1(L8_1, L9_1)
L7_1 = RegisterServerCallback
L8_1 = "email:getEmails"
function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = Phones
  L2_2 = L1_2
  L1_2 = L1_2.getEquippedImei
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = Phones
    L3_2 = L2_2
    L2_2 = L2_2.getEmail
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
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
    L4_2 = L4_2.getCharacterId
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
  end
  L5_2 = L2_2 or L5_2
  if L2_2 then
    L5_2 = L3_1
    L6_2 = L2_2
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
  end
  return L5_2
end
L7_1(L8_1, L9_1)
L7_1 = RegisterServerCallback
L8_1 = "email:getSentEmails"
function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = Phones
  L2_2 = L1_2
  L1_2 = L1_2.getEquippedImei
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = Phones
    L3_2 = L2_2
    L2_2 = L2_2.getEmail
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
  end
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = L4_1
  L4_2 = L2_2
  return L3_2(L4_2)
end
L7_1(L8_1, L9_1)
L7_1 = RegisterServerCallback
L8_1 = "email:sendEmail"
function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = Phones
    L4_2 = L3_2
    L3_2 = L3_2.getEmail
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  A1_2.sender = L3_2
  L4_2 = sendEmail
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L4_2 = false ~= L4_2
  return L4_2
end
L7_1(L8_1, L9_1)
L7_1 = RegisterServerCallback
L8_1 = "email:deleteEmail"
function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = Phones
    L4_2 = L3_2
    L3_2 = L3_2.getEmail
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = "DELETE FROM okp_email_recipients WHERE email_id = ? AND recipient_email = ?"
  L6_2 = {}
  L7_2 = A1_2
  L8_2 = L3_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2(L5_2, L6_2)
  L4_2 = true
  return L4_2
end
L7_1(L8_1, L9_1)
L7_1 = RegisterServerCallback
L8_1 = "email:readEmail"
function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = Phones
    L4_2 = L3_2
    L3_2 = L3_2.getEmail
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = "UPDATE okp_email_recipients SET `read` = 1 WHERE email_id = ? AND recipient_email = ?"
  L6_2 = {}
  L7_2 = A1_2
  L8_2 = L3_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2(L5_2, L6_2)
  L4_2 = true
  return L4_2
end
L7_1(L8_1, L9_1)
L7_1 = RegisterServerCallback
L8_1 = "email:registerEmail"
function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A1_2.name
  L3_2 = L2_2
  L2_2 = L2_2.gsub
  L4_2 = "[^%w_-.]"
  L5_2 = ""
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A1_2.name = L2_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = Phones
    L4_2 = L3_2
    L3_2 = L3_2.getEmail
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  L4_2 = A1_2.name
  L5_2 = "@"
  L6_2 = Config
  L6_2 = L6_2.Email
  L6_2 = L6_2.email_domain
  L4_2 = L4_2 .. L5_2 .. L6_2
  L5_2 = MySQL
  L5_2 = L5_2.scalar
  L5_2 = L5_2.await
  L6_2 = "SELECT 1 FROM okp_email_accounts WHERE address = ? LIMIT 1"
  L7_2 = {}
  L8_2 = L4_2
  L7_2[1] = L8_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = notifyDI
    L7_2 = A0_2
    L8_2 = {}
    L8_2.app = "email"
    L9_2 = Locales
    L9_2 = L9_2.error
    L8_2.title = L9_2
    L9_2 = Locales
    L9_2 = L9_2.email_already_exists
    L8_2.text = L9_2
    L8_2.duration = 5000
    L6_2(L7_2, L8_2)
    L6_2 = false
    return L6_2
  end
  if L2_2 and not L3_2 then
    L6_2 = MySQL
    L6_2 = L6_2.transaction
    L6_2 = L6_2.await
    L7_2 = {}
    L8_2 = {}
    L8_2.query = "INSERT INTO okp_email_accounts (address, password) VALUES (?, ?)"
    L9_2 = {}
    L10_2 = L4_2
    L11_2 = GetPasswordHash
    L12_2 = A1_2.password
    L11_2, L12_2 = L11_2(L12_2)
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L9_2[3] = L12_2
    L8_2.values = L9_2
    L9_2 = {}
    L9_2.query = "UPDATE okokphone_phones SET email = ? WHERE imei = ?"
    L10_2 = {}
    L11_2 = L4_2
    L12_2 = L2_2
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L9_2.values = L10_2
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L6_2 = L6_2(L7_2)
    L7_2 = L4_2 or L7_2
    if not L6_2 or not L4_2 then
      L7_2 = false
    end
    return L7_2
  end
  L6_2 = notifyDI
  L7_2 = A0_2
  L8_2 = {}
  L8_2.app = "email"
  L9_2 = Locales
  L9_2 = L9_2.error
  L8_2.title = L9_2
  L9_2 = Locales
  L9_2 = L9_2.something_went_wrong
  L8_2.text = L9_2
  L8_2.duration = 5000
  L6_2(L7_2, L8_2)
  L6_2 = false
  return L6_2
end
L7_1(L8_1, L9_1)
L7_1 = RegisterServerCallback
L8_1 = "email:logout"
function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = Phones
  L2_2 = L1_2
  L1_2 = L1_2.getEquippedImei
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = MySQL
    L2_2 = L2_2.prepare
    L2_2 = L2_2.await
    L3_2 = "UPDATE okokphone_phones SET email = NULL WHERE imei = ?"
    L4_2 = {}
    L5_2 = L1_2
    L4_2[1] = L5_2
    L2_2(L3_2, L4_2)
    L2_2 = true
    return L2_2
  end
  L2_2 = false
  return L2_2
end
L7_1(L8_1, L9_1)
L7_1 = RegisterNetEventOK
L8_1 = "email:triggerAction"
function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = tonumber
  L2_2 = source
  L1_2 = L1_2(L2_2)
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = Phones
    L4_2 = L3_2
    L3_2 = L3_2.getEmail
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  if not L3_2 then
    return
  end
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = "SELECT actions FROM okp_email_emails WHERE id = ? LIMIT 1"
  L6_2 = {}
  L7_2 = A0_2.emailId
  L6_2[1] = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L5_2 = json
  L5_2 = L5_2.decode
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  actions = L5_2
  L5_2 = {}
  L6_2 = nil
  L7_2 = ipairs
  L8_2 = actions
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
  for L11_2, L12_2 in L7_2, L8_2, L9_2, L10_2 do
    L13_2 = L12_2.id
    L14_2 = A0_2.actionId
    if L13_2 ~= L14_2 then
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L5_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    else
      L13_2 = {}
      L14_2 = L12_2.id
      L13_2.id = L14_2
      L14_2 = L12_2.label
      L13_2.label = L14_2
      L14_2 = L12_2.event
      L13_2.event = L14_2
      L14_2 = L12_2.exports
      L13_2.exports = L14_2
      L14_2 = L12_2.server
      L13_2.server = L14_2
      L14_2 = L12_2.data
      L13_2.data = L14_2
      L6_2 = L13_2
    end
  end
  if not L6_2 then
    return
  end
  L7_2 = MySQL
  L7_2 = L7_2.prepare
  L7_2 = L7_2.await
  L8_2 = "UPDATE okp_email_emails SET actions = ? WHERE id = ?"
  L9_2 = {}
  L10_2 = json
  L10_2 = L10_2.encode
  L11_2 = L5_2
  L10_2 = L10_2(L11_2)
  L11_2 = A0_2.emailId
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L7_2(L8_2, L9_2)
  L7_2 = L6_2.server
  if L7_2 then
    L7_2 = L6_2.exports
    if L7_2 then
      L7_2 = L1_1
      L8_2 = L6_2.exports
      L9_2 = L6_2.data
      L10_2 = A0_2.emailId
      L7_2(L8_2, L9_2, L10_2)
    end
  end
  L7_2 = L6_2.event
  if L7_2 then
    L7_2 = triggerClientEvent
    L8_2 = "email:triggerEvent"
    L9_2 = L1_2
    L10_2 = L6_2
    L7_2(L8_2, L9_2, L10_2)
  end
end
L7_1(L8_1, L9_1)
L7_1 = exports
L8_1 = "sendEmail"
L9_1 = sendEmail
L7_1(L8_1, L9_1)
L7_1 = exports
L8_1 = "getEmails"
L9_1 = L3_1
L7_1(L8_1, L9_1)
L7_1 = exports
L8_1 = "createEmail"
L9_1 = L5_1
L7_1(L8_1, L9_1)
L7_1 = exports
L8_1 = "resetEmailPassword"
L9_1 = L6_1
L7_1(L8_1, L9_1)
L7_1 = exports
L8_1 = "getEmailAddressFromSource"
function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = Phones
  L2_2 = L1_2
  L1_2 = L1_2.getEquippedImei
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = Phones
    L3_2 = L2_2
    L2_2 = L2_2.getEmail
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
  end
  return L2_2
end
L7_1(L8_1, L9_1)
L7_1 = exports
L8_1 = "getEmailAddressFromImei"
function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Phones
  L2_2 = L1_2
  L1_2 = L1_2.getEmail
  L3_2 = A0_2
  return L1_2(L2_2, L3_2)
end
L7_1(L8_1, L9_1)
L7_1 = exports
L8_1 = "getEmailAddressFromCharId"
L9_1 = L2_1
L7_1(L8_1, L9_1)
L7_1 = Config
L7_1 = L7_1.Email
L7_1 = L7_1.enable_qbcore_email_convert
if L7_1 then
  L7_1 = RegisterCommand
  L8_1 = "convertqbmail"
  function L9_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2
    L0_2 = print
    L1_2 = "Converting QB Emails To okokPhone emails"
    L0_2(L1_2)
    L0_2 = Ok
    L0_2 = L0_2.print
    L0_2 = L0_2.warn
    L1_2 = "Button Data is not supported and will not be converted"
    L0_2(L1_2)
    L0_2 = print
    L1_2 = "fetching emails"
    L0_2(L1_2)
    L0_2 = MySQL
    L0_2 = L0_2.query
    L0_2 = L0_2.await
    L1_2 = "SELECT * FROM player_mails"
    L0_2 = L0_2(L1_2)
    L1_2 = print
    L2_2 = "Found %s emails"
    L3_2 = L2_2
    L2_2 = L2_2.format
    L4_2 = #L0_2
    L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
    L1_2(L2_2, L3_2, L4_2)
  end
  L10_1 = true
  L7_1(L8_1, L9_1, L10_1)
end
L7_1 = Config
L7_1 = L7_1.Email
L7_1 = L7_1.qb_phone_compatibility
if L7_1 then
  L7_1 = RegisterNetEvent
  L8_1 = "qb-phone:server:sendNewMail"
  function L9_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
    L1_2 = tonumber
    L2_2 = source
    L1_2 = L1_2(L2_2)
    L2_2 = Phones
    L3_2 = L2_2
    L2_2 = L2_2.getEquippedImei
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
    if not L2_2 then
      return
    end
    L3_2 = Phones
    L4_2 = L3_2
    L3_2 = L3_2.getEmail
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    if not L3_2 then
      return
    end
    L4_2 = {}
    L5_2 = A0_2.button
    if L5_2 then
      L5_2 = A0_2.button
      L5_2 = L5_2.buttonEvent
      if L5_2 then
        L5_2 = #L4_2
        L5_2 = L5_2 + 1
        L6_2 = {}
        L7_2 = tostring
        L8_2 = math
        L8_2 = L8_2.random
        L9_2 = 1000
        L10_2 = 9999
        L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
        L7_2 = L7_2(L8_2, L9_2, L10_2)
        L6_2.id = L7_2
        L7_2 = Config
        L7_2 = L7_2.Email
        L7_2 = L7_2.default_qb_mail_button_label
        L6_2.label = L7_2
        L7_2 = A0_2.button
        L7_2 = L7_2.buttonEvent
        L6_2.event = L7_2
        L7_2 = A0_2.button
        L7_2 = L7_2.isServer
        L7_2 = true == L7_2
        L6_2.server = L7_2
        L7_2 = A0_2.button
        L7_2 = L7_2.buttonData
        L6_2.data = L7_2
        L4_2[L5_2] = L6_2
      end
    end
    L5_2 = sendEmail
    L6_2 = {}
    L7_2 = A0_2.message
    L6_2.body = L7_2
    L7_2 = A0_2.sender
    L6_2.sender = L7_2
    L7_2 = {}
    L8_2 = L3_2
    L7_2[1] = L8_2
    L6_2.recipients = L7_2
    L7_2 = A0_2.subject
    L6_2.subject = L7_2
    L6_2.actions = L4_2
    L5_2(L6_2)
    L5_2 = notifyDI
    L6_2 = L1_2
    L7_2 = {}
    L7_2.app = "email"
    L8_2 = Locales
    L8_2 = L8_2.new_mail
    L7_2.title = L8_2
    L8_2 = A0_2.subject
    L7_2.text = L8_2
    L7_2.duration = 3000
    L5_2(L6_2, L7_2)
  end
  L7_1(L8_1, L9_1)
  L7_1 = exportProvider
  L8_1 = "qb-phone"
  L9_1 = "sendNewMailToOffline"
  function L10_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
    L2_2 = Phones
    L3_2 = L2_2
    L2_2 = L2_2.getLastPhoneUsed
    L4_2 = A0_2
    L2_2 = L2_2(L3_2, L4_2)
    if not L2_2 then
      return
    end
    L3_2 = Phones
    L4_2 = L3_2
    L3_2 = L3_2.getEmail
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    if not L3_2 then
      return
    end
    L4_2 = {}
    L5_2 = A1_2.button
    if L5_2 then
      L5_2 = A1_2.button
      L5_2 = L5_2.buttonEvent
      if L5_2 then
        L5_2 = #L4_2
        L5_2 = L5_2 + 1
        L6_2 = {}
        L7_2 = tostring
        L8_2 = math
        L8_2 = L8_2.random
        L9_2 = 1000
        L10_2 = 9999
        L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L8_2(L9_2, L10_2)
        L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
        L6_2.id = L7_2
        L7_2 = Config
        L7_2 = L7_2.Email
        L7_2 = L7_2.default_qb_mail_button_label
        L6_2.label = L7_2
        L7_2 = A1_2.button
        L7_2 = L7_2.buttonEvent
        L6_2.event = L7_2
        L7_2 = A1_2.button
        L7_2 = L7_2.isServer
        L7_2 = true == L7_2
        L6_2.server = L7_2
        L7_2 = A1_2.button
        L7_2 = L7_2.buttonData
        L6_2.data = L7_2
        L4_2[L5_2] = L6_2
      end
    end
    L5_2 = MySQL
    L5_2 = L5_2.insert
    L5_2 = L5_2.await
    L6_2 = "INSERT INTO okp_email_emails (sender, recipients, subject, body, actions) VALUES (?,?,?,?,?)"
    L7_2 = {}
    L8_2 = A1_2.sender
    L9_2 = json
    L9_2 = L9_2.encode
    L10_2 = {}
    L11_2 = L3_2
    L10_2[1] = L11_2
    L9_2 = L9_2(L10_2)
    L10_2 = A1_2.subject
    L11_2 = A1_2.message
    L12_2 = json
    L12_2 = L12_2.encode
    L13_2 = L4_2
    L12_2, L13_2 = L12_2(L13_2)
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L7_2[3] = L10_2
    L7_2[4] = L11_2
    L7_2[5] = L12_2
    L7_2[6] = L13_2
    L5_2(L6_2, L7_2)
  end
  L7_1(L8_1, L9_1, L10_1)
end
