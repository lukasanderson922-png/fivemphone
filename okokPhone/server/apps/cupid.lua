local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = GetResourceKvpString
L1_1 = DeleteResourceKvp
L2_1 = FindKvp
L3_1 = {}
L4_1 = {}
L5_1 = {}
L4_1.online = L5_1
function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.online
  L2_2 = L2_2[A1_2]
  return L2_2
end
L4_1.getSourceFromUserId = L5_1
function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = pairs
  L3_2 = A0_2.online
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    if L7_2 == A1_2 then
      return L6_2
    end
  end
end
L4_1.getUserIdFromSource = L5_1
function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = tonumber
  L2_2 = L0_1
  L3_2 = "cupid:imei:%s"
  L4_2 = L3_2
  L3_2 = L3_2.format
  L5_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2, L4_2, L5_2)
  return L1_2(L2_2, L3_2, L4_2, L5_2)
end
L4_1.getUserIdFromImei = L5_1
function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = SetResourceKvp
  L3_2 = "cupid:imei:%s"
  L4_2 = L3_2
  L3_2 = L3_2.format
  L5_2 = A0_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = tostring
  L5_2 = A1_2
  L4_2, L5_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2)
end
L4_1.associateImeiWithUserId = L5_1
L5_1 = RegisterServerCallback
L6_1 = "cupid:register"
function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = GetPasswordHash
  L4_2 = A1_2.password
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2.username
  L5_2 = L4_2
  L4_2 = L4_2.lower
  L4_2 = L4_2(L5_2)
  A1_2.username = L4_2
  L4_2 = MySQL
  L4_2 = L4_2.insert
  L4_2 = L4_2.await
  L5_2 = "INSERT INTO okp_cupid_accounts (username, password, name, avatar, bio, gender, birthdate, pictures, preference) VALUES (?,?,?,?,?,?,?,?,?)"
  L6_2 = {}
  L7_2 = A1_2.username
  L8_2 = L3_2
  L9_2 = A1_2.name
  L10_2 = A1_2.avatar
  L11_2 = A1_2.bio
  L12_2 = A1_2.gender
  L13_2 = A1_2.birthdate
  L14_2 = json
  L14_2 = L14_2.encode
  L15_2 = A1_2.pictures
  L14_2 = L14_2(L15_2)
  L15_2 = A1_2.preference
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  L6_2[5] = L11_2
  L6_2[6] = L12_2
  L6_2[7] = L13_2
  L6_2[8] = L14_2
  L6_2[9] = L15_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_1.online
  L5_2[L4_2] = A0_2
  L5_2 = L4_1.associateImeiWithUserId
  L6_2 = L2_2
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L5_2 = {}
  L5_2.user_id = L4_2
  L6_2 = A1_2.name
  L5_2.name = L6_2
  L6_2 = A1_2.username
  L5_2.username = L6_2
  L6_2 = A1_2.bio
  L5_2.bio = L6_2
  L6_2 = A1_2.avatar
  L5_2.avatar = L6_2
  L6_2 = A1_2.pictures
  L5_2.pictures = L6_2
  L6_2 = A1_2.birthdate
  L5_2.birthdate = L6_2
  L6_2 = A1_2.gender
  L5_2.gender = L6_2
  L6_2 = A1_2.preference
  L5_2.preference = L6_2
  return L5_2
end
L5_1(L6_1, L7_1)
L5_1 = RegisterServerCallback
L6_1 = "cupid:autoLogin"
function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = Phones
  L2_2 = L1_2
  L1_2 = L1_2.getEquippedImei
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = L4_1.getUserIdFromImei
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = MySQL
  L3_2 = L3_2.prepare
  L3_2 = L3_2.await
  L4_2 = "SELECT * FROM okp_cupid_accounts WHERE user_id = ? LIMIT 1"
  L5_2 = {}
  L6_2 = L2_2
  L5_2[1] = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = json
    L4_2 = L4_2.decode
    L5_2 = L3_2.pictures
    L4_2 = L4_2(L5_2)
    L3_2.pictures = L4_2
    L4_2 = L4_1.online
    L4_2[L2_2] = A0_2
  end
  L4_2 = L3_2 or L4_2
  if not L3_2 then
    L4_2 = false
  end
  return L4_2
end
L5_1(L6_1, L7_1)
L5_1 = RegisterServerCallback
L6_1 = "cupid:login"
function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A1_2.username
  L4_2 = L3_2
  L3_2 = L3_2.lower
  L3_2 = L3_2(L4_2)
  A1_2.username = L3_2
  L3_2 = MySQL
  L3_2 = L3_2.prepare
  L3_2 = L3_2.await
  L4_2 = "SELECT * FROM okp_cupid_accounts WHERE username = ? LIMIT 1"
  L5_2 = {}
  L6_2 = A1_2.username
  L5_2[1] = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L3_2.password
    if L4_2 then
      goto lbl_29
    end
  end
  L4_2 = false
  do return L4_2 end
  ::lbl_29::
  L4_2 = L3_2.user_id
  L5_2 = VerifyPasswordHash
  L6_2 = A1_2.password
  L7_2 = L3_2.password
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = L4_1.online
  L5_2[L4_2] = A0_2
  L5_2 = L4_1.associateImeiWithUserId
  L6_2 = L2_2
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L5_2 = json
  L5_2 = L5_2.decode
  L6_2 = L3_2.pictures
  L5_2 = L5_2(L6_2)
  L3_2.pictures = L5_2
  return L3_2
end
L5_1(L6_1, L7_1)
L5_1 = RegisterNetEventOK
L6_1 = "cupid:logout"
function L7_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L0_2 = tonumber
  L1_2 = source
  L0_2 = L0_2(L1_2)
  L1_2 = Phones
  L2_2 = L1_2
  L1_2 = L1_2.getEquippedImei
  L3_2 = L0_2
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    return
  end
  L2_2 = L4_1.getUserIdFromImei
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L3_2 = L1_1
  L4_2 = "cupid:imei:%s"
  L5_2 = L4_2
  L4_2 = L4_2.format
  L6_2 = L1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = L4_1.online
  L3_2[L2_2] = nil
end
L5_1(L6_1, L7_1)
L5_1 = RegisterNetEventOK
L6_1 = "cupid:updateAvatar"
function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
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
  L3_2 = L4_1.getUserIdFromImei
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = "UPDATE okp_cupid_accounts SET avatar = ? WHERE user_id = ?"
  L6_2 = {}
  L7_2 = A0_2
  L8_2 = L3_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2(L5_2, L6_2)
end
L5_1(L6_1, L7_1)
L5_1 = RegisterNetEventOK
L6_1 = "cupid:updateName"
function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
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
  L3_2 = L4_1.getUserIdFromImei
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = "UPDATE okp_cupid_accounts SET name = ? WHERE user_id = ?"
  L6_2 = {}
  L7_2 = A0_2
  L8_2 = L3_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2(L5_2, L6_2)
end
L5_1(L6_1, L7_1)
L5_1 = RegisterNetEventOK
L6_1 = "cupid:updateBio"
function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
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
  L3_2 = L4_1.getUserIdFromImei
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = "UPDATE okp_cupid_accounts SET bio = ? WHERE user_id = ?"
  L6_2 = {}
  L7_2 = A0_2
  L8_2 = L3_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2(L5_2, L6_2)
end
L5_1(L6_1, L7_1)
L5_1 = RegisterNetEventOK
L6_1 = "cupid:updatePictures"
function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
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
  L3_2 = L4_1.getUserIdFromImei
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = "UPDATE okp_cupid_accounts SET pictures = ? WHERE user_id = ?"
  L6_2 = {}
  L7_2 = json
  L7_2 = L7_2.encode
  L8_2 = A0_2
  L7_2 = L7_2(L8_2)
  L8_2 = L3_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2(L5_2, L6_2)
end
L5_1(L6_1, L7_1)
L5_1 = RegisterNetEventOK
L6_1 = "cupid:updatePreference"
function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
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
  L3_2 = L4_1.getUserIdFromImei
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = "UPDATE okp_cupid_accounts SET preference = ? WHERE user_id = ?"
  L6_2 = {}
  L7_2 = A0_2
  L8_2 = L3_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2(L5_2, L6_2)
end
L5_1(L6_1, L7_1)
L5_1 = RegisterServerCallback
L6_1 = "cupid:getUsers"
function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L4_1
  L2_2 = L1_2
  L1_2 = L1_2.getUserIdFromSource
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L1_2 or not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = MySQL
  L3_2 = L3_2.prepare
  L3_2 = L3_2.await
  L4_2 = "SELECT gender FROM okp_cupid_accounts WHERE user_id = ? LIMIT 1"
  L5_2 = {}
  L6_2 = L1_2
  L5_2[1] = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = error
    L5_2 = "Error getting cupid users for source: %s with imei: %s, Gender not found"
    L6_2 = L5_2
    L5_2 = L5_2.format
    L7_2 = A0_2
    L8_2 = L2_2
    L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L5_2(L6_2, L7_2, L8_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  end
  L4_2 = [[
SELECT a.*
FROM okp_cupid_accounts a
LEFT JOIN okp_cupid_likes l1 ON a.user_id = l1.liked_id AND l1.liker_id = @user_id
LEFT JOIN okp_cupid_likes l2 ON a.user_id = l2.liker_id AND l2.liked_id = @user_id
LEFT JOIN okp_cupid_matches m1 ON a.user_id = m1.user1_id AND m1.user2_id = @user_id
LEFT JOIN okp_cupid_matches m2 ON a.user_id = m2.user2_id AND m2.user1_id = @user_id
JOIN okp_cupid_accounts u ON a.gender = u.preference AND u.user_id = @user_id
WHERE l1.liker_id IS NULL
AND (l2.status IS NULL OR l2.status <> 'disliked')
AND a.user_id <> @user_id
AND m1.user2_id IS NULL
AND m2.user1_id IS NULL
      ]]
  L5_2 = {}
  L5_2["@user_id"] = L1_2
  L6_2 = MySQL
  L6_2 = L6_2.query
  L6_2 = L6_2.await
  L7_2 = L4_2
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
  for L11_2, L12_2 in L7_2, L8_2, L9_2, L10_2 do
    L13_2 = json
    L13_2 = L13_2.decode
    L14_2 = L12_2.pictures
    L13_2 = L13_2(L14_2)
    L12_2.pictures = L13_2
  end
  return L6_2
end
L5_1(L6_1, L7_1)
L5_1 = RegisterServerCallback
L6_1 = "cupid:getChats"
function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L4_1
  L2_2 = L1_2
  L1_2 = L1_2.getUserIdFromSource
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = [[
            SELECT
                m.match_id,
                CASE
                    WHEN m.user1_id = @user_id THEN m.user2_id
                    ELSE m.user1_id
                END as matched_user_id,
                u.name,
                u.avatar,
                m.last_message
            FROM okp_cupid_matches m
            JOIN okp_cupid_accounts u ON u.user_id = CASE
                                                        WHEN m.user1_id = @user_id THEN m.user2_id
                                                        ELSE m.user1_id
                                                    END
            WHERE (m.user1_id = @user_id OR m.user2_id = @user_id) AND (m.match_id IS NOT NULL)
            GROUP BY m.match_id
            ]]
  L3_2 = {}
  L3_2["@user_id"] = L1_2
  L4_2 = MySQL
  L4_2 = L4_2.query
  L4_2 = L4_2.await
  L5_2 = L2_2
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  return L4_2
end
L5_1(L6_1, L7_1)
L5_1 = RegisterServerCallback
L6_1 = "cupid:getMessages"
function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L4_1
  L3_2 = L2_2
  L2_2 = L2_2.getUserIdFromSource
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = MySQL
  L3_2 = L3_2.query
  L3_2 = L3_2.await
  L4_2 = "SELECT * FROM okokphone_chat_messages WHERE chat_id = ? AND app = 'cupid'"
  L5_2 = {}
  L6_2 = A1_2
  L5_2[1] = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_1
  L5_2 = L3_1
  L5_2 = L5_2[A1_2]
  if not L5_2 then
    L5_2 = {}
  end
  L4_2[A1_2] = L5_2
  L4_2 = L3_1
  L4_2 = L4_2[A1_2]
  L5_2 = L3_1
  L5_2 = L5_2[A1_2]
  L5_2 = #L5_2
  L5_2 = L5_2 + 1
  L4_2[L5_2] = A0_2
  L4_2 = Player
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2.state
  L5_2 = L4_2
  L4_2 = L4_2.set
  L6_2 = "cupid:chat"
  L7_2 = A1_2
  L8_2 = false
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L3_2 or L4_2
  if not L3_2 then
    L4_2 = false
  end
  return L4_2
end
L5_1(L6_1, L7_1)
L5_1 = RegisterNetEventOK
L6_1 = "cupid:like"
function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = tonumber
  L2_2 = source
  L1_2 = L1_2(L2_2)
  L2_2 = L4_1
  L3_2 = L2_2
  L2_2 = L2_2.getUserIdFromSource
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = MySQL
  L3_2 = L3_2.prepare
  L3_2 = L3_2.await
  L4_2 = "SELECT liker_id FROM okp_cupid_likes WHERE liker_id = ? AND liked_id = ? LIMIT 1"
  L5_2 = {}
  L6_2 = A0_2.userId
  L7_2 = L2_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L2_2
    L5_2 = A0_2.userId
    if L4_2 > L5_2 then
      L6_2 = L5_2
      L5_2 = L4_2
      L4_2 = L6_2
    end
    L6_2 = MySQL
    L6_2 = L6_2.prepare
    L6_2 = L6_2.await
    L7_2 = "INSERT INTO okp_cupid_matches (user1_id, user2_id) VALUES (?,?)"
    L8_2 = {}
    L9_2 = L4_2
    L10_2 = L5_2
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L6_2 = L6_2(L7_2, L8_2)
    if not L6_2 then
      return
    end
    L7_2 = MySQL
    L7_2 = L7_2.prepare
    L7_2 = L7_2.await
    L8_2 = "SELECT name, avatar FROM okp_cupid_accounts WHERE user_id = ? LIMIT 1"
    L9_2 = {}
    L10_2 = L2_2
    L9_2[1] = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = MySQL
    L8_2 = L8_2.prepare
    L8_2 = L8_2.await
    L9_2 = "SELECT name, avatar FROM okp_cupid_accounts WHERE user_id = ? LIMIT 1"
    L10_2 = {}
    L11_2 = A0_2.userId
    L10_2[1] = L11_2
    L8_2 = L8_2(L9_2, L10_2)
    if not L7_2 or not L8_2 then
      return
    end
    L9_2 = triggerClientEvent
    L10_2 = "cupid:matched"
    L11_2 = L1_2
    L12_2 = {}
    L13_2 = L7_2.name
    L12_2.user1_name = L13_2
    L13_2 = L8_2.name
    L12_2.user2_name = L13_2
    L13_2 = L7_2.avatar
    L12_2.user1_avatar = L13_2
    L13_2 = L8_2.avatar
    L12_2.user2_avatar = L13_2
    L9_2(L10_2, L11_2, L12_2)
    L9_2 = L4_1.online
    L10_2 = A0_2.userId
    L9_2 = L9_2[L10_2]
    if L9_2 then
      L9_2 = Phones
      L10_2 = L9_2
      L9_2 = L9_2.getEquippedImei
      L11_2 = L4_1.online
      L12_2 = A0_2.userId
      L11_2 = L11_2[L12_2]
      L9_2 = L9_2(L10_2, L11_2)
      if L9_2 then
        L10_2 = Phones
        L11_2 = L10_2
        L10_2 = L10_2.pushNotifyViaImei
        L12_2 = L9_2
        L13_2 = {}
        L13_2.app = "cupid"
        L14_2 = Locales
        L14_2 = L14_2.new_match
        L13_2.title = L14_2
        L14_2 = Locales
        L14_2 = L14_2.you_matched_with
        L15_2 = L14_2
        L14_2 = L14_2.format
        L16_2 = L7_2.name
        L14_2 = L14_2(L15_2, L16_2)
        L13_2.message = L14_2
        L10_2(L11_2, L12_2, L13_2)
      end
    end
    return
  else
    L4_2 = MySQL
    L4_2 = L4_2.insert
    L4_2 = L4_2.await
    L5_2 = "INSERT INTO okp_cupid_likes (liker_id, liked_id, status) VALUES (?,?,?)"
    L6_2 = {}
    L7_2 = L2_2
    L8_2 = A0_2.userId
    L9_2 = A0_2.status
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L6_2[3] = L9_2
    L4_2(L5_2, L6_2)
  end
end
L5_1(L6_1, L7_1)
L5_1 = RegisterNetEventOK
L6_1 = "cupid:unmatch"
function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = tonumber
  L2_2 = source
  L1_2 = L1_2(L2_2)
  L2_2 = L4_1
  L3_2 = L2_2
  L2_2 = L2_2.getUserIdFromSource
  L4_2 = source
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = MySQL
  L3_2 = L3_2.prepare
  L3_2 = L3_2.await
  L4_2 = "SELECT user1_id, user2_id FROM okp_cupid_matches WHERE match_id = ? LIMIT 1"
  L5_2 = {}
  L6_2 = A0_2
  L5_2[1] = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L4_2 = L3_2.user1_id
  if L4_2 == L2_2 then
    L4_2 = L3_2.user2_id
    if L4_2 then
      goto lbl_30
    end
  end
  L4_2 = L3_2.user1_id
  ::lbl_30::
  L5_2 = MySQL
  L5_2 = L5_2.transaction
  L5_2 = L5_2.await
  L6_2 = {}
  L7_2 = {}
  L7_2.query = "DELETE FROM okp_cupid_likes WHERE (liker_id = ? AND liked_id = ?) OR (liker_id = ? AND liked_id = ?)"
  L8_2 = {}
  L9_2 = L2_2
  L10_2 = L4_2
  L11_2 = L4_2
  L12_2 = L2_2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L8_2[3] = L11_2
  L8_2[4] = L12_2
  L7_2.values = L8_2
  L8_2 = {}
  L8_2.query = "DELETE FROM okp_cupid_matches WHERE match_id = ?"
  L9_2 = {}
  L10_2 = A0_2
  L9_2[1] = L10_2
  L8_2.values = L9_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2 = L5_2(L6_2)
  L6_2 = L3_1
  L6_2[A0_2] = nil
end
L5_1(L6_1, L7_1)
L5_1 = RegisterNetEventOK
L6_1 = "cupid:closeChat"
function L7_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L0_2 = tonumber
  L1_2 = source
  L0_2 = L0_2(L1_2)
  L1_2 = L4_1
  L2_2 = L1_2
  L1_2 = L1_2.getUserIdFromSource
  L3_2 = L0_2
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    return
  end
  L2_2 = pairs
  L3_2 = L3_1
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = L7_2[1]
    if L8_2 == L0_2 then
      L7_2[1] = nil
      break
    else
      L8_2 = L7_2[2]
      if L8_2 == L0_2 then
        L7_2[2] = nil
        break
      end
    end
  end
  L2_2 = Player
  L3_2 = L0_2
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.state
  L3_2 = L2_2
  L2_2 = L2_2.set
  L4_2 = "cupid:chat"
  L5_2 = nil
  L6_2 = false
  L2_2(L3_2, L4_2, L5_2, L6_2)
end
L5_1(L6_1, L7_1)
L5_1 = RegisterNetEventOK
L6_1 = "cupid:leaveChat"
function L7_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L0_2 = tonumber
  L1_2 = source
  L0_2 = L0_2(L1_2)
  L1_2 = pairs
  L2_2 = L3_1
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = L6_2[1]
    if L7_2 == L0_2 then
      L6_2[1] = nil
      break
    else
      L6_2[2] = nil
      break
    end
  end
end
L5_1(L6_1, L7_1)
L5_1 = AddEventHandler
L6_1 = "okokPhone:Server:PhoneEquipped"
function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = L4_1.getUserIdFromImei
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L5_2 = L4_1.online
  L6_2 = L4_2 or L6_2
  if not L4_2 then
    L6_2 = nil
  end
  L5_2[A0_2] = L6_2
end
L5_1(L6_1, L7_1)
L5_1 = AddEventHandler
L6_1 = "playerDropped"
function L7_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L0_2 = tonumber
  L1_2 = source
  L0_2 = L0_2(L1_2)
  L1_2 = pairs
  L2_2 = L4_1.online
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    if L6_2 == L0_2 then
      L7_2 = L4_1.online
      L7_2[L5_2] = nil
    end
  end
  L1_2 = pairs
  L2_2 = L3_1
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = L6_2[1]
    if L7_2 == L0_2 then
      L6_2[1] = nil
      break
    else
      L6_2[2] = nil
      break
    end
  end
end
L5_1(L6_1, L7_1)
L5_1 = RegisterNetEventOK
L6_1 = "cupid:sendMessage"
function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L1_2 = tonumber
  L2_2 = source
  L1_2 = L1_2(L2_2)
  L2_2 = L4_1
  L3_2 = L2_2
  L2_2 = L2_2.getUserIdFromSource
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.match_id
  L4_2 = A0_2.message
  if not L2_2 or not L3_2 then
    return
  end
  L5_2 = genUUID
  L5_2 = L5_2()
  L4_2.id = L5_2
  L5_2 = tostring
  L6_2 = L2_2
  L5_2 = L5_2(L6_2)
  L4_2.author = L5_2
  L5_2 = genTimestamp
  L5_2 = L5_2()
  L4_2.timestamp = L5_2
  L5_2 = MySQL
  L5_2 = L5_2.transaction
  L5_2 = L5_2.await
  L6_2 = {}
  L7_2 = {}
  L7_2.query = "INSERT INTO okokphone_chat_messages (app, id, chat_id, author, text, media_type, media_src, audio, gps, timestamp) VALUES (?,?,?,?,?,?,?,?,?,?)"
  L8_2 = {}
  L9_2 = "cupid"
  L10_2 = L4_2.id
  L11_2 = L3_2
  L12_2 = L4_2.author
  L13_2 = L4_2.text
  L14_2 = L4_2.media_type
  L15_2 = L4_2.media_src
  L16_2 = L4_2.audio
  L17_2 = L4_2.gps
  L18_2 = L4_2.timestamp
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L8_2[3] = L11_2
  L8_2[4] = L12_2
  L8_2[5] = L13_2
  L8_2[6] = L14_2
  L8_2[7] = L15_2
  L8_2[8] = L16_2
  L8_2[9] = L17_2
  L8_2[10] = L18_2
  L7_2.values = L8_2
  L8_2 = {}
  L8_2.query = "UPDATE okp_cupid_matches SET last_message = ? WHERE match_id = ?"
  L9_2 = {}
  L10_2 = L4_2.text
  L11_2 = L3_2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.values = L9_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    return
  end
  L6_2 = MySQL
  L6_2 = L6_2.prepare
  L6_2 = L6_2.await
  L7_2 = "SELECT user1_id, user2_id FROM okp_cupid_matches WHERE match_id = ? LIMIT 1"
  L8_2 = {}
  L9_2 = L3_2
  L8_2[1] = L9_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    return
  end
  L7_2 = L6_2.user1_id
  if L7_2 == L2_2 then
    L7_2 = L6_2.user2_id
    if L7_2 then
      goto lbl_80
    end
  end
  L7_2 = L6_2.user1_id
  ::lbl_80::
  L8_2 = L4_1
  L9_2 = L8_2
  L8_2 = L8_2.getSourceFromUserId
  L10_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L9_2 = false
    L10_2 = L3_1
    L10_2 = L10_2[L3_2]
    if L10_2 then
      L10_2 = ipairs
      L11_2 = L3_1
      L11_2 = L11_2[L3_2]
      L10_2, L11_2, L12_2, L13_2 = L10_2(L11_2)
      for L14_2, L15_2 in L10_2, L11_2, L12_2, L13_2 do
        if L15_2 == L8_2 then
          L9_2 = true
          break
        end
      end
    end
    if L9_2 then
      L10_2 = triggerClientEvent
      L11_2 = "cupid:receiveMessage"
      L12_2 = L8_2
      L13_2 = {}
      L13_2.matchId = L3_2
      L13_2.msg = A0_2
      L10_2(L11_2, L12_2, L13_2)
    else
      L10_2 = Phones
      L11_2 = L10_2
      L10_2 = L10_2.getEquippedImei
      L12_2 = L8_2
      L10_2 = L10_2(L11_2, L12_2)
      if L10_2 then
        L11_2 = MySQL
        L11_2 = L11_2.prepare
        L11_2 = L11_2.await
        L12_2 = "SELECT name FROM okp_cupid_accounts WHERE user_id = ? LIMIT 1"
        L13_2 = {}
        L14_2 = L2_2
        L13_2[1] = L14_2
        L11_2 = L11_2(L12_2, L13_2)
        if not L11_2 then
          L11_2 = "Someone"
        end
        L12_2 = L11_2
        L13_2 = L4_2.text
        if not L13_2 then
          L13_2 = L4_2.media_type
          if L13_2 then
            L13_2 = "Sent a %s"
            L14_2 = L13_2
            L13_2 = L13_2.format
            L15_2 = L4_2.media_type
            L13_2 = L13_2(L14_2, L15_2)
            if L13_2 then
              goto lbl_146
            end
          end
          L13_2 = "Sent a message"
        end
        ::lbl_146::
        L14_2 = Phones
        L15_2 = L14_2
        L14_2 = L14_2.pushNotifyViaImei
        L16_2 = L10_2
        L17_2 = {}
        L17_2.app = "cupid"
        L17_2.title = L12_2
        L19_2 = L13_2
        L18_2 = L13_2.sub
        L20_2 = 1
        L21_2 = 50
        L18_2 = L18_2(L19_2, L20_2, L21_2)
        L20_2 = L13_2
        L19_2 = L13_2.len
        L19_2 = L19_2(L20_2)
        if L19_2 > 50 then
          L19_2 = "..."
          if L19_2 then
            goto lbl_165
          end
        end
        L19_2 = ""
        ::lbl_165::
        L18_2 = L18_2 .. L19_2
        L17_2.message = L18_2
        L18_2 = {}
        L18_2.matchId = L3_2
        L17_2.data = L18_2
        L14_2(L15_2, L16_2, L17_2)
      else
      end
    end
  end
end
L5_1(L6_1, L7_1)
