local L0_1, L1_1, L2_1
L0_1 = RegisterServerCallback
L1_1 = "gallery:getMedia"
function L2_1(A0_2)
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
    L2_2 = L2_2.getPhoneData
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
  end
  if not L2_2 then
    return
  end
  L3_2 = "SELECT * FROM okokphone_media WHERE id IN ('%s') ORDER BY timestamp DESC"
  L4_2 = L3_2
  L3_2 = L3_2.format
  L5_2 = table
  L5_2 = L5_2.concat
  L6_2 = L2_2.gallery
  L7_2 = "','"
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = MySQL
  L4_2 = L4_2.query
  L4_2 = L4_2.await
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  return L4_2
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerCallback
L1_1 = "gallery:deleteMedia"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = Phones
    L4_2 = L3_2
    L3_2 = L3_2.getPhoneData
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  if not L3_2 then
    return
  end
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L3_2.gallery
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
  for L9_2, L10_2 in L5_2, L6_2, L7_2, L8_2 do
    L11_2 = A1_2[L10_2]
    if not L11_2 then
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L4_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  L5_2 = MySQL
  L5_2 = L5_2.update
  L6_2 = "UPDATE okokphone_phones SET gallery = ? WHERE imei = ?"
  L7_2 = {}
  L8_2 = json
  L8_2 = L8_2.encode
  L9_2 = L4_2
  L8_2 = L8_2(L9_2)
  L9_2 = L2_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L5_2(L6_2, L7_2)
  L5_2 = true
  return L5_2
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerCallback
L1_1 = "gallery:createAlbum"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = Phones
    L4_2 = L3_2
    L3_2 = L3_2.getPhoneData
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  if not L3_2 then
    return
  end
  L4_2 = {}
  L5_2 = genUUID
  L5_2 = L5_2()
  L4_2.id = L5_2
  L5_2 = A1_2.name
  L4_2.name = L5_2
  L5_2 = A1_2.media
  L4_2.media = L5_2
  L5_2 = getTimeMs
  L5_2 = L5_2()
  L4_2.timestamp = L5_2
  L5_2 = L3_2.albums
  L6_2 = L3_2.albums
  L6_2 = #L6_2
  L6_2 = L6_2 + 1
  L5_2[L6_2] = L4_2
  L5_2 = MySQL
  L5_2 = L5_2.update
  L6_2 = "UPDATE okokphone_phones SET albums = ? WHERE imei = ?"
  L7_2 = {}
  L8_2 = json
  L8_2 = L8_2.encode
  L9_2 = L3_2.albums
  L8_2 = L8_2(L9_2)
  L9_2 = L2_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L5_2(L6_2, L7_2)
  return L4_2
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerCallback
L1_1 = "gallery:addToAlbum"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = Phones
    L4_2 = L3_2
    L3_2 = L3_2.getPhoneData
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  if not L3_2 then
    return
  end
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L2_3 = ipairs
    L3_3 = A0_3.media
    L2_3, L3_3, L4_3, L5_3 = L2_3(L3_3)
    for L6_3, L7_3 in L2_3, L3_3, L4_3, L5_3 do
      L8_3 = L7_3.id
      if L8_3 == A1_3 then
        L8_3 = false
        return L8_3
      end
    end
    L2_3 = true
    return L2_3
  end
  L5_2 = ipairs
  L6_2 = L3_2.albums
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
  for L9_2, L10_2 in L5_2, L6_2, L7_2, L8_2 do
    L11_2 = L10_2.id
    L12_2 = A1_2.id
    if L11_2 == L12_2 then
      L11_2 = ipairs
      L12_2 = A1_2.media
      L11_2, L12_2, L13_2, L14_2 = L11_2(L12_2)
      for L15_2, L16_2 in L11_2, L12_2, L13_2, L14_2 do
        L17_2 = L4_2
        L18_2 = L10_2
        L19_2 = L16_2.id
        L17_2 = L17_2(L18_2, L19_2)
        if L17_2 then
          L17_2 = table
          L17_2 = L17_2.insert
          L18_2 = L10_2.media
          L19_2 = L16_2
          L17_2(L18_2, L19_2)
        end
      end
      break
    end
  end
  L5_2 = MySQL
  L5_2 = L5_2.update
  L6_2 = "UPDATE okokphone_phones SET albums = ? WHERE imei = ?"
  L7_2 = {}
  L8_2 = json
  L8_2 = L8_2.encode
  L9_2 = L3_2.albums
  L8_2 = L8_2(L9_2)
  L9_2 = L2_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L5_2(L6_2, L7_2)
  L5_2 = true
  return L5_2
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerCallback
L1_1 = "gallery:removeFromAlbum"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = Phones
    L4_2 = L3_2
    L3_2 = L3_2.getPhoneData
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  if not L3_2 then
    return
  end
  L4_2 = ipairs
  L5_2 = L3_2.albums
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
  for L8_2, L9_2 in L4_2, L5_2, L6_2, L7_2 do
    L10_2 = L9_2.id
    L11_2 = A1_2.albumId
    if L10_2 == L11_2 then
      L10_2 = {}
      L11_2 = ipairs
      L12_2 = L9_2.media
      L11_2, L12_2, L13_2, L14_2 = L11_2(L12_2)
      for L15_2, L16_2 in L11_2, L12_2, L13_2, L14_2 do
        L17_2 = L16_2.id
        L18_2 = A1_2.mediaId
        if L17_2 ~= L18_2 then
          L17_2 = table
          L17_2 = L17_2.insert
          L18_2 = L10_2
          L19_2 = L16_2
          L17_2(L18_2, L19_2)
        end
      end
      L9_2.media = L10_2
      break
    end
  end
  L4_2 = MySQL
  L4_2 = L4_2.update
  L5_2 = "UPDATE okokphone_phones SET albums = ? WHERE imei = ?"
  L6_2 = {}
  L7_2 = json
  L7_2 = L7_2.encode
  L8_2 = L3_2.albums
  L7_2 = L7_2(L8_2)
  L8_2 = L2_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2(L5_2, L6_2)
  L4_2 = true
  return L4_2
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerCallback
L1_1 = "gallery:deleteAlbum"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = Phones
    L4_2 = L3_2
    L3_2 = L3_2.getPhoneData
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  if not L3_2 then
    return
  end
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L3_2.albums
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
  for L9_2, L10_2 in L5_2, L6_2, L7_2, L8_2 do
    L11_2 = L10_2.id
    if L11_2 ~= A1_2 then
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L4_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  L5_2 = MySQL
  L5_2 = L5_2.update
  L6_2 = "UPDATE okokphone_phones SET albums = ? WHERE imei = ?"
  L7_2 = {}
  L8_2 = json
  L8_2 = L8_2.encode
  L9_2 = L4_2
  L8_2 = L8_2(L9_2)
  L9_2 = L2_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L5_2(L6_2, L7_2)
  L5_2 = true
  return L5_2
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerCallback
L1_1 = "gallery:getAlbums"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = Phones
  L2_2 = L1_2
  L1_2 = L1_2.getEquippedImei
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = Phones
    L3_2 = L2_2
    L2_2 = L2_2.getPhoneDataByKey
    L4_2 = L1_2
    L5_2 = "albums"
    L2_2 = L2_2(L3_2, L4_2, L5_2)
  end
  return L2_2
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerCallback
L1_1 = "gallery:saveMessageMedia"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if not A1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = Phones
    L4_2 = L3_2
    L3_2 = L3_2.getPhoneData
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
  L5_2 = "SELECT id FROM okokphone_media WHERE src = ? LIMIT 1"
  L6_2 = {}
  L7_2 = A1_2
  L6_2[1] = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L5_2 = L3_2.gallery
  L6_2 = L3_2.gallery
  L6_2 = #L6_2
  L6_2 = L6_2 + 1
  L5_2[L6_2] = L4_2
  L5_2 = MySQL
  L5_2 = L5_2.prepare
  L5_2 = L5_2.await
  L6_2 = "UPDATE okokphone_phones SET gallery = ? WHERE imei = ?"
  L7_2 = {}
  L8_2 = json
  L8_2 = L8_2.encode
  L9_2 = L3_2.gallery
  L8_2 = L8_2(L9_2)
  L9_2 = L2_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L5_2(L6_2, L7_2)
  L5_2 = true
  return L5_2
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEventOK
L1_1 = "gallery:shareMedia"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = Player
  L3_2 = source
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.state
  L2_2 = L2_2["okokPhone:name"]
  L3_2 = Phones
  L4_2 = L3_2
  L3_2 = L3_2.getEquippedImei
  L5_2 = A0_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L4_2 = Phones
  L5_2 = L4_2
  L4_2 = L4_2.getPhoneDataByKey
  L6_2 = L3_2
  L7_2 = "gallery"
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if not L4_2 then
    return
  end
  L5_2 = ipairs
  L6_2 = A1_2
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
  for L9_2, L10_2 in L5_2, L6_2, L7_2, L8_2 do
    L11_2 = Ok
    L11_2 = L11_2.table
    L11_2 = L11_2.contains
    L12_2 = L4_2
    L13_2 = L10_2
    L11_2 = L11_2(L12_2, L13_2)
    if not L11_2 then
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L4_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  L5_2 = MySQL
  L5_2 = L5_2.update
  L5_2 = L5_2.await
  L6_2 = "UPDATE okokphone_phones SET gallery = ? WHERE imei = ?"
  L7_2 = {}
  L8_2 = json
  L8_2 = L8_2.encode
  L9_2 = L4_2
  L8_2 = L8_2(L9_2)
  L9_2 = L3_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L5_2(L6_2, L7_2)
  L5_2 = notifyDI
  L6_2 = A0_2
  L7_2 = {}
  L7_2.app = "gallery"
  L7_2.duration = 4000
  L8_2 = Locales
  L8_2 = L8_2.received_media
  L7_2.title = L8_2
  L8_2 = "%s %s"
  L9_2 = L8_2
  L8_2 = L8_2.format
  L10_2 = Locales
  L10_2 = L10_2.from
  L11_2 = L2_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L7_2.text = L8_2
  L5_2(L6_2, L7_2)
end
L0_1(L1_1, L2_1)
