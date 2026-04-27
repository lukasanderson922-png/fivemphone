local L0_1, L1_1, L2_1
L0_1 = RegisterServerCallback
L1_1 = "getHistory"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = Phones
  L2_2 = L1_2
  L1_2 = L1_2.getPhoneNumber
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    return
  end
  L2_2 = MySQL
  L2_2 = L2_2.query
  L2_2 = L2_2.await
  L3_2 = "SELECT id,caller, receiver, type, duration, timestamp FROM okokphone_call_logs WHERE (caller = ? and caller_history = 1) OR (receiver = ? and receiver_history = 1) ORDER BY timestamp DESC"
  L4_2 = {}
  L5_2 = L1_2
  L6_2 = L1_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  return L2_2
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerCallback
L1_1 = "updateContacts"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = MySQL
  L3_2 = L3_2.update
  L4_2 = "UPDATE okokphone_phones SET contacts = ? WHERE imei = ?"
  L5_2 = {}
  L6_2 = json
  L6_2 = L6_2.encode
  L7_2 = A1_2
  L6_2 = L6_2(L7_2)
  L7_2 = L2_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L3_2(L4_2, L5_2)
  L3_2 = true
  return L3_2
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEventOK
L1_1 = "shareContact"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = tonumber
  L2_2 = source
  L1_2 = L1_2(L2_2)
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = Phones
  L4_2 = L3_2
  L3_2 = L3_2.getEquippedImei
  L5_2 = L1_2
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
  L5_2 = {}
  L6_2 = L4_2.name
  L5_2.name = L6_2
  L6_2 = L4_2.avatar
  L5_2.avatar = L6_2
  L6_2 = L4_2.phone_number
  L5_2.phoneNumber = L6_2
  L6_2 = L4_2.email
  L5_2.email = L6_2
  L6_2 = getTimeMs
  L6_2 = L6_2()
  L5_2.timestamp = L6_2
  L6_2 = MySQL
  L6_2 = L6_2.prepare
  L6_2 = L6_2.await
  L7_2 = "SELECT `contacts` FROM okokphone_phones WHERE imei = ? LIMIT 1"
  L8_2 = {}
  L9_2 = L2_2
  L8_2[1] = L9_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    return
  end
  L7_2 = json
  L7_2 = L7_2.decode
  L8_2 = L6_2
  L7_2 = L7_2(L8_2)
  L6_2 = L7_2
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
  for L11_2, L12_2 in L7_2, L8_2, L9_2, L10_2 do
    L13_2 = L12_2.phoneNumber
    L14_2 = L4_2.phone_number
    if L13_2 == L14_2 then
      return
    end
  end
  L7_2 = #L6_2
  L7_2 = L7_2 + 1
  L6_2[L7_2] = L5_2
  L7_2 = MySQL
  L7_2 = L7_2.prepare
  L7_2 = L7_2.await
  L8_2 = "UPDATE okokphone_phones SET contacts = ? WHERE imei = ?"
  L9_2 = {}
  L10_2 = json
  L10_2 = L10_2.encode
  L11_2 = L6_2
  L10_2 = L10_2(L11_2)
  L11_2 = L2_2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L7_2(L8_2, L9_2)
  L7_2 = triggerClientEvent
  L8_2 = "NotifyNewContactReceived"
  L9_2 = A0_2
  L10_2 = L5_2
  L11_2 = L6_2
  L7_2(L8_2, L9_2, L10_2, L11_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEventOK
L1_1 = "deletePhoneLog"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = Phones
  L2_2 = L1_2
  L1_2 = L1_2.getPhoneNumber
  L3_2 = source
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    return
  end
  L2_2 = [[
UPDATE okokphone_call_logs
      SET caller_history = CASE WHEN id = '%s' AND caller = '%s' THEN 0 ELSE caller_history END,
          receiver_history = CASE WHEN id = '%s' AND receiver = '%s' THEN 0 ELSE receiver_history END
      WHERE id = '%s' AND (caller = '%s' OR receiver = '%s')]]
  L3_2 = L2_2
  L2_2 = L2_2.format
  L4_2 = A0_2
  L5_2 = L1_2
  L6_2 = A0_2
  L7_2 = L1_2
  L8_2 = A0_2
  L9_2 = L1_2
  L10_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L3_2 = MySQL
  L3_2 = L3_2.prepare
  L4_2 = L2_2
  L3_2(L4_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerCallback
L1_1 = "getBlocklist"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = Phones
  L2_2 = L1_2
  L1_2 = L1_2.getPhoneNumber
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    return
  end
  L2_2 = MySQL
  L2_2 = L2_2.query
  L2_2 = L2_2.await
  L3_2 = "SELECT blocked_number FROM okokphone_blocklist WHERE blocker_number = ? ORDER BY id DESC"
  L4_2 = {}
  L5_2 = L1_2
  L4_2[1] = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = {}
  L4_2 = 1
  L5_2 = #L2_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = #L3_2
    L8_2 = L8_2 + 1
    L9_2 = L2_2[L7_2]
    L9_2 = L9_2.blocked_number
    L3_2[L8_2] = L9_2
  end
  return L3_2
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEventOK
L1_1 = "blockNumber"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = tonumber
  L2_2 = source
  L1_2 = L1_2(L2_2)
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getPhoneNumber
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = MySQL
  L3_2 = L3_2.insert
  L3_2 = L3_2.await
  L4_2 = "INSERT INTO okokphone_blocklist (blocker_number, blocked_number) VALUES (?, ?)"
  L5_2 = {}
  L6_2 = L2_2
  L7_2 = A0_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L3_2(L4_2, L5_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEventOK
L1_1 = "unblockNumber"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = tonumber
  L2_2 = source
  L1_2 = L1_2(L2_2)
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getPhoneNumber
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = MySQL
  L3_2 = L3_2.prepare
  L4_2 = "DELETE FROM okokphone_blocklist WHERE blocker_number = ? AND blocked_number = ?"
  L5_2 = {}
  L6_2 = L2_2
  L7_2 = A0_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L3_2(L4_2, L5_2)
end
L0_1(L1_1, L2_1)
L0_1 = MySQL
L0_1 = L0_1.ready
function L1_1()
  local L0_2, L1_2, L2_2
  L0_2 = xpcall
  function L1_2()
    local L0_3, L1_3
    L0_3 = MySQL
    L0_3 = L0_3.scalar
    L0_3 = L0_3.await
    L1_3 = "SELECT 1 FROM okokphone_blocklist"
    return L0_3(L1_3)
  end
  L2_2 = noop
  L0_2 = L0_2(L1_2, L2_2)
  if not L0_2 then
    L1_2 = MySQL
    L1_2 = L1_2.query
    L1_2 = L1_2.await
    L2_2 = [[
CREATE TABLE IF NOT EXISTS `okokphone_blocklist` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `blocker_number` varchar(10) NOT NULL,
  `blocked_number` varchar(10) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `blocker_number_blocked_number` (`blocker_number`,`blocked_number`),
  KEY `blocker_number` (`blocker_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;]]
    L1_2(L2_2)
  end
end
L0_1(L1_1)
