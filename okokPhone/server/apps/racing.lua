local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1
L0_1 = triggerClientEvent
L1_1 = tonumber
L2_1 = Config
L2_1 = L2_1.Racing
L2_1 = L2_1.finish_timeout
L2_1 = L2_1 * 1000
L3_1 = Config
L3_1 = L3_1.Racing
L3_1 = L3_1.public_races
L3_1 = L3_1.automatic_start_delay
L3_1 = L3_1 * 1000
L4_1 = math
L4_1 = L4_1.round
L5_1 = L3_1 * 0.2
L4_1 = L4_1(L5_1)
L5_1 = {}
function L6_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L0_2 = ""
  L1_2 = 1
  L2_2 = 6
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = L0_2
    L6_2 = string
    L6_2 = L6_2.char
    L7_2 = math
    L7_2 = L7_2.random
    L8_2 = 65
    L9_2 = 90
    L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L5_2 = L5_2 .. L6_2
    L0_2 = L5_2
  end
  L1_2 = L5_1
  L1_2 = L1_2[L0_2]
  if L1_2 then
    L1_2 = L6_1
    L1_2 = L1_2()
    if L1_2 then
      goto lbl_27
    end
  end
  L1_2 = L0_2
  ::lbl_27::
  return L1_2
end
function L7_1(A0_2)
  local L1_2
  L1_2 = raceStates
  L1_2 = L1_2.none
  L1_2 = A0_2 ~= L1_2
  return L1_2
end
function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = nil
  L3_2 = Ok
  L3_2 = L3_2.array
  L3_2 = L3_2.filter
  L4_2 = A0_2.participants
  function L5_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.source
    L2_3 = A1_2
    if L1_3 ~= L2_3 then
      L1_3 = true
      return L1_3
    else
      L1_3 = {}
      L2_3 = A1_2
      L1_3.source = L2_3
      L2_3 = A0_3.userId
      L1_3.userId = L2_3
      L2_2 = L1_3
      L1_3 = false
      return L1_3
    end
  end
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.participants = L3_2
  return L2_2
end
function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Player
  L2_2 = L1_1
  L3_2 = A0_2
  L2_2, L3_2 = L2_2(L3_2)
  L1_2 = L1_2(L2_2, L3_2)
  L1_2 = L1_2.state
  L1_2 = L1_2["okokPhone:racing:currentRace"]
  return L1_2
end
function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = Player
  L3_2 = L1_1
  L4_2 = A0_2
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2.state
  L3_2 = L2_2
  L2_2 = L2_2.set
  L4_2 = "okokPhone:racing:currentRace"
  L5_2 = A1_2
  L6_2 = false
  L2_2(L3_2, L4_2, L5_2, L6_2)
end
function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Player
  L2_2 = L1_1
  L3_2 = A0_2
  L2_2, L3_2 = L2_2(L3_2)
  L1_2 = L1_2(L2_2, L3_2)
  L1_2 = L1_2.state
  L1_2 = L1_2["okokPhone:racing:accountId"]
  return L1_2
end
function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = Player
  L3_2 = L1_1
  L4_2 = A0_2
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2.state
  L3_2 = L2_2
  L2_2 = L2_2.set
  L4_2 = "okokPhone:racing:accountId"
  L5_2 = A1_2
  L6_2 = false
  L2_2(L3_2, L4_2, L5_2, L6_2)
end
function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = Config
  L1_2 = L1_2.Racing
  L1_2 = L1_2.fallbackPublicRoute
  if not L1_2 then
    L1_2 = {}
    L1_2.title = "Test Route"
    L1_2.zone_name = "TERMINA"
    L1_2.checkpoints = "[{\"x\":902.8487548828125,\"y\":-3227.42529296875,\"z\":5.48296737670898},{\"x\":966.0536499023438,\"y\":-3228.037353515625,\"z\":5.45306777954101},{\"x\":1064.186279296875,\"y\":-3228.225341796875,\"z\":5.4698781967163},{\"x\":1079.5660400390626,\"y\":-3184.25537109375,\"z\":5.45731401443481},{\"x\":1080.8372802734376,\"y\":-3002.92333984375,\"z\":5.48825168609619},{\"x\":985.7046508789063,\"y\":-3004.125,\"z\":5.47932863235473},{\"x\":881.343017578125,\"y\":-3002.0517578125,\"z\":5.47763156890869},{\"x\":882.0929565429688,\"y\":-3218.0810546875,\"z\":5.48672676086425}]"
  end
  L2_2 = table
  L2_2 = L2_2.concat
  L3_2 = Config
  L3_2 = L3_2.Racing
  L3_2 = L3_2.public_races
  L3_2 = L3_2.routes
  L4_2 = " OR id = "
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = MySQL
  L3_2 = L3_2.query
  L3_2 = L3_2.await
  L4_2 = "SELECT id FROM okp_racing_routes WHERE id = %s"
  L5_2 = L4_2
  L4_2 = L4_2.format
  L6_2 = L2_2
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L4_2(L5_2, L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L4_2 = #L3_2
  if L4_2 > 0 then
    L4_2 = #L3_2
    if 1 == L4_2 then
      L4_2 = L3_2[1]
      L4_2 = L4_2.id
      if L4_2 then
        goto lbl_43
      end
    end
    L4_2 = math
    L4_2 = L4_2.random
    L5_2 = #L3_2
    L4_2 = L4_2(L5_2)
    L4_2 = L3_2[L4_2]
    L4_2 = L4_2.id
    ::lbl_43::
    L5_2 = MySQL
    L5_2 = L5_2.prepare
    L5_2 = L5_2.await
    L6_2 = "SELECT title, zone_name, checkpoints FROM okp_racing_routes WHERE id = ?"
    L7_2 = {}
    L8_2 = L4_2
    L7_2[1] = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L1_2 = L5_2
    if not L1_2 then
      return
    end
  end
  L4_2 = math
  L4_2 = L4_2.random
  L5_2 = Config
  L5_2 = L5_2.Racing
  L5_2 = L5_2.public_races
  L5_2 = L5_2.prize
  L5_2 = L5_2.minimum
  L6_2 = Config
  L6_2 = L6_2.Racing
  L6_2 = L6_2.public_races
  L6_2 = L6_2.prize
  L6_2 = L6_2.maximum
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = 0
  L6_2 = {}
  L7_2 = ipairs
  L8_2 = json
  L8_2 = L8_2.decode
  L9_2 = L1_2.checkpoints
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L8_2(L9_2)
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  for L11_2, L12_2 in L7_2, L8_2, L9_2, L10_2 do
    L13_2 = #L6_2
    L13_2 = L13_2 + 1
    L14_2 = vector3
    L15_2 = L12_2.x
    L16_2 = L12_2.y
    L17_2 = L12_2.z
    L14_2 = L14_2(L15_2, L16_2, L17_2)
    L6_2[L13_2] = L14_2
  end
  L7_2 = math
  L7_2 = L7_2.random
  L8_2 = Config
  L8_2 = L8_2.Racing
  L8_2 = L8_2.public_races
  L8_2 = L8_2.laps
  L8_2 = L8_2.minimum
  L9_2 = Config
  L9_2 = L9_2.Racing
  L9_2 = L9_2.public_races
  L9_2 = L9_2.laps
  L9_2 = L9_2.maximum
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = {}
  L8_2.creator = -1
  L9_2 = {}
  L8_2.participants = L9_2
  L9_2 = {}
  L8_2.abandoned = L9_2
  L8_2.winner = nil
  L8_2.prize = L4_2
  L8_2.entry_fee = L5_2
  L9_2 = L1_2.zone_name
  L8_2.zone_name = L9_2
  L8_2.type = "public"
  L8_2.checkpoints = L6_2
  L9_2 = raceStates
  L9_2 = L9_2.none
  L8_2.state = L9_2
  L8_2.endingTimeout = 0
  L8_2.laps = L7_2
  L8_2.startTime = nil
  L5_1.public = L8_2
  if A0_2 then
    L8_2 = pairs
    L9_2 = Phones
    L9_2 = L9_2.equipped
    L8_2, L9_2, L10_2, L11_2 = L8_2(L9_2)
    for L12_2, L13_2 in L8_2, L9_2, L10_2, L11_2 do
      L14_2 = Phones
      L15_2 = L14_2
      L14_2 = L14_2.pushNotifyViaImei
      L16_2 = L13_2.imei
      L17_2 = {}
      L17_2.app = "racing"
      L18_2 = Locales
      L18_2 = L18_2.new_race_available
      L17_2.title = L18_2
      L18_2 = Locales
      L18_2 = L18_2.a_new_public_race_has_been_created
      L17_2.message = L18_2
      L14_2(L15_2, L16_2, L17_2)
    end
    L8_2 = [[
%s
**%s:** %s
**%s:** $%s]]
    L9_2 = L8_2
    L8_2 = L8_2.format
    L10_2 = Locales
    L10_2 = L10_2.a_new_public_race_has_been_created
    if not L10_2 then
      L10_2 = "A new public race has been created"
    end
    L11_2 = Locales
    L11_2 = L11_2.laps
    if not L11_2 then
      L11_2 = "Laps"
    end
    L12_2 = L7_2
    L13_2 = Locales
    L13_2 = L13_2.prize
    if not L13_2 then
      L13_2 = "Prize"
    end
    L14_2 = L4_2
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L9_2 = {}
    L9_2.color = 16776960
    L10_2 = Locales
    L10_2 = L10_2.new_race_available
    L9_2.title = L10_2
    L9_2.description = L8_2
    L10_2 = {}
    L10_2.name = "Racing System"
    L11_2 = Logos
    L11_2 = L11_2.Racing
    L10_2.icon_url = L11_2
    L9_2.author = L10_2
    L10_2 = {}
    L11_2 = {}
    L12_2 = Locales
    L12_2 = L12_2.zone
    if not L12_2 then
      L12_2 = "Zone"
    end
    L11_2.name = L12_2
    L12_2 = L1_2.zone_name
    L11_2.value = L12_2
    L11_2.inline = true
    L12_2 = {}
    L13_2 = Locales
    L13_2 = L13_2.laps
    if not L13_2 then
      L13_2 = "Laps"
    end
    L12_2.name = L13_2
    L13_2 = tostring
    L14_2 = L7_2
    L13_2 = L13_2(L14_2)
    L12_2.value = L13_2
    L12_2.inline = true
    L13_2 = {}
    L14_2 = Locales
    L14_2 = L14_2.prize
    if not L14_2 then
      L14_2 = "Prize"
    end
    L13_2.name = L14_2
    L14_2 = "$"
    L15_2 = tostring
    L16_2 = L4_2
    L15_2 = L15_2(L16_2)
    L14_2 = L14_2 .. L15_2
    L13_2.value = L14_2
    L13_2.inline = true
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L10_2[3] = L13_2
    L9_2.fields = L10_2
    L10_2 = discord
    L10_2 = L10_2.genTimestamp
    L10_2 = L10_2()
    L9_2.timestamp = L10_2
    L10_2 = discord
    L11_2 = L10_2
    L10_2 = L10_2.sendAppHook
    L12_2 = {}
    L12_2.app = "racing"
    L12_2.username = "Racing"
    L13_2 = Logos
    L13_2 = L13_2.Racing
    L12_2.avatar_url = L13_2
    L12_2.data = L9_2
    L10_2(L11_2, L12_2)
  end
end
function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.prize
  L2_2 = A0_2.winner
  if not L2_2 then
    return
  end
  L2_2 = MySQL
  L2_2 = L2_2.prepare
  L2_2 = L2_2.await
  L3_2 = "UPDATE okp_racing_stats SET earnings = earnings + ?, pending_balance = pending_balance + ? WHERE id = ?"
  L4_2 = {}
  L5_2 = L1_2
  L6_2 = L1_2
  L7_2 = A0_2.winner
  L7_2 = L7_2.userId
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L2_2(L3_2, L4_2)
end
function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = A0_2.winner
  if not L1_2 then
    return
  end
  L1_2 = calculate_race_results
  L2_2 = A0_2.participants
  L1_2 = L1_2(L2_2)
  L2_2 = Config
  L2_2 = L2_2.Racing
  L2_2 = L2_2.public_races
  L2_2 = L2_2.loser_prize
  L2_2 = L2_2.finished
  L3_2 = Config
  L3_2 = L3_2.Racing
  L3_2 = L3_2.public_races
  L3_2 = L3_2.loser_prize
  L3_2 = L3_2.didnt_finish
  L4_2 = "UPDATE okp_racing_stats SET wins = wins + 1, elo = ?, pending_balance = pending_balance + ?, earnings = earnings + ? WHERE id = ?"
  L5_2 = "UPDATE okp_racing_stats SET losses = losses + 1, elo = ?, pending_balance = pending_balance + ?, earnings = earnings + ? WHERE id = ?"
  L6_2 = ipairs
  L7_2 = L1_2
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
  for L10_2, L11_2 in L6_2, L7_2, L8_2, L9_2 do
    L12_2 = A0_2.winner
    L12_2 = L12_2.userId
    L13_2 = L11_2.userId
    if L12_2 == L13_2 then
      L12_2 = A0_2.prize
      if L12_2 then
        goto lbl_38
      end
    end
    L12_2 = L11_2.finished
    L12_2 = L2_2 or L12_2
    if not L12_2 or not L2_2 then
      L12_2 = L3_2
    end
    ::lbl_38::
    L13_2 = MySQL
    L13_2 = L13_2.update
    L14_2 = A0_2.winner
    L14_2 = L14_2.userId
    L15_2 = L11_2.userId
    L14_2 = L4_2 or L14_2
    if L14_2 ~= L15_2 or not L4_2 then
      L14_2 = L5_2
    end
    L15_2 = {}
    L16_2 = L11_2.newElo
    L17_2 = L12_2
    L18_2 = L12_2
    L19_2 = L11_2.userId
    L15_2[1] = L16_2
    L15_2[2] = L17_2
    L15_2[3] = L18_2
    L15_2[4] = L19_2
    L13_2(L14_2, L15_2)
  end
end
function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L5_1
  L1_2 = L1_2[A0_2]
  if not L1_2 then
    return
  end
  L2_2 = CreateThread
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L0_3 = ipairs
    L1_3 = L1_2.participants
    L0_3, L1_3, L2_3, L3_3 = L0_3(L1_3)
    for L4_3, L5_3 in L0_3, L1_3, L2_3, L3_3 do
      L6_3 = L9_1
      L7_3 = L5_3.source
      L6_3 = L6_3(L7_3)
      L7_3 = A0_2
      if L6_3 == L7_3 then
        L7_3 = L10_1
        L8_3 = L5_3.source
        L9_3 = nil
        L7_3(L8_3, L9_3)
        L7_3 = L0_1
        L8_3 = "racing:completed"
        L9_3 = L5_3.source
        L7_3(L8_3, L9_3)
        L7_3 = notifyDI
        L8_3 = L5_3.source
        L9_3 = {}
        L9_3.app = "racing"
        L10_3 = Locales
        L10_3 = L10_3.race_finished
        L9_3.title = L10_3
        L9_3.text = ""
        L9_3.duration = 5000
        L7_3(L8_3, L9_3)
      end
    end
  end
  L2_2(L3_2)
  L2_2 = raceStates
  L2_2 = L2_2.finished
  L1_2.state = L2_2
  if "public" == A0_2 then
    L2_2 = L15_1
    L3_2 = L1_2
    L2_2(L3_2)
    L2_2 = SetTimeout
    L3_2 = Config
    L3_2 = L3_2.Racing
    L3_2 = L3_2.public_races
    L3_2 = L3_2.cooldown
    function L4_2()
      local L0_3, L1_3
      L0_3 = L13_1
      L1_3 = true
      L0_3(L1_3)
    end
    L2_2(L3_2, L4_2)
  else
    L2_2 = L14_1
    L3_2 = L1_2
    L2_2(L3_2)
  end
end
function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L5_1
  L1_2 = L1_2[A0_2]
  if not L1_2 then
    return
  end
  L2_2 = GetGameTimer
  L2_2 = L2_2()
  L2_2 = L2_2 + 10
  L3_2 = raceStates
  L3_2 = L3_2.active
  L1_2.state = L3_2
  L3_2 = L5_1
  L3_2 = L3_2[A0_2]
  L3_2.startTime = L2_2
  L3_2 = ipairs
  L4_2 = L1_2.participants
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = L0_1
    L10_2 = "racing:started"
    L11_2 = L8_2.source
    L9_2(L10_2, L11_2)
  end
  L3_2 = SetTimeout
  L4_2 = Config
  L4_2 = L4_2.Racing
  L4_2 = L4_2.end_timeout
  function L5_2()
    local L0_3, L1_3
    L1_3 = A0_2
    L0_3 = L1_2
    L0_3 = L0_3[L1_3]
    if L0_3 then
      L1_3 = A0_2
      L0_3 = L1_2
      L0_3 = L0_3[L1_3]
      L0_3 = L0_3.startTime
      L1_3 = L2_2
      if L0_3 == L1_3 then
        L0_3 = L16_1
        L1_3 = A0_2
        L0_3(L1_3)
      end
    end
  end
  L3_2(L4_2, L5_2)
end
L18_1 = RegisterNetEventOK
L19_1 = "racing:withdrawBalance"
function L20_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L0_2 = L1_1
  L1_2 = source
  L0_2 = L0_2(L1_2)
  L1_2 = L9_1
  L2_2 = L0_2
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = notifyDI
    L2_2 = {}
    L2_2.app = "racing"
    L2_2.title = "Unavailable"
    L2_2.text = "You can't withdraw right now"
    L2_2.duration = 4000
    L1_2(L2_2)
    return
  end
  L1_2 = Utils
  L2_2 = L1_2
  L1_2 = L1_2.getPlayerObject
  L3_2 = L0_2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L11_1
  L3_2 = L0_2
  L2_2 = L2_2(L3_2)
  if not L1_2 or not L2_2 then
    return
  end
  L3_2 = MySQL
  L3_2 = L3_2.prepare
  L3_2 = L3_2.await
  L4_2 = "SELECT pending_balance FROM okp_racing_stats WHERE id = ? LIMIT 1"
  L5_2 = {}
  L6_2 = L2_2
  L5_2[1] = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L4_2 = Utils
  L5_2 = L4_2
  L4_2 = L4_2.addAccountMoney
  L6_2 = Config
  L6_2 = L6_2.Racing
  L6_2 = L6_2.account_name
  L7_2 = L3_2
  L8_2 = L1_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = MySQL
  L4_2 = L4_2.update
  L4_2 = L4_2.await
  L5_2 = "UPDATE okp_racing_stats SET pending_balance = 0 WHERE id = ?"
  L6_2 = {}
  L7_2 = L2_2
  L6_2[1] = L7_2
  L4_2(L5_2, L6_2)
end
L18_1(L19_1, L20_1)
L18_1 = RegisterServerCallback
L19_1 = "racing:getPublicRace"
function L20_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = L5_1.public
  L1_2 = table
  L1_2 = L1_2.sort
  L2_2 = L0_2.participants
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.finished
    if L2_3 then
      L2_3 = A1_3.finished
      if not L2_3 then
        L2_3 = true
        return L2_3
    end
    else
      L2_3 = A0_3.finished
      if not L2_3 then
        L2_3 = A1_3.finished
        if L2_3 then
          L2_3 = false
          return L2_3
      end
      else
        L2_3 = A0_3.finishTime
        L3_3 = A1_3.finishTime
        L2_3 = L2_3 < L3_3
        return L2_3
      end
    end
  end
  L1_2(L2_2, L3_2)
  L1_2 = {}
  L2_2 = L0_2.zone_name
  L1_2.zone_name = L2_2
  L2_2 = L0_2.startTimestamp
  L1_2.startTime = L2_2
  L2_2 = L0_2.participants
  L1_2.participants = L2_2
  L2_2 = L0_2.prize
  L1_2.prize = L2_2
  L2_2 = L0_2.state
  L1_2.state = L2_2
  return L1_2
end
L18_1(L19_1, L20_1)
L18_1 = RegisterNetEventOK
L19_1 = "racing:login"
function L20_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L0_2 = L1_1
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
    L2_2 = L2_2.getCharacterId
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
  end
  if not L1_2 or not L2_2 then
    return
  end
  L3_2 = MySQL
  L3_2 = L3_2.prepare
  L3_2 = L3_2.await
  L4_2 = "SELECT id FROM okp_racing_stats WHERE char_id = ?"
  L5_2 = {}
  L6_2 = L2_2
  L5_2[1] = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L12_1
    L5_2 = L0_2
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
    return
  end
  L4_2 = Utils
  L5_2 = L4_2
  L4_2 = L4_2.getCharacterName
  L6_2 = L1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = Phones
  L6_2 = L5_2
  L5_2 = L5_2.getEquippedImei
  L7_2 = L0_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L6_2 = DropPlayer
    L7_2 = tostring
    L8_2 = L0_2
    L7_2 = L7_2(L8_2)
    L8_2 = "EXECUTED_EVENT_WITHOUT_PHONE"
    L6_2(L7_2, L8_2)
    return
  end
  L6_2 = Phones
  L7_2 = L6_2
  L6_2 = L6_2.getPhoneDataByKey
  L8_2 = L5_2
  L9_2 = "avatar"
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = MySQL
  L7_2 = L7_2.insert
  L7_2 = L7_2.await
  L8_2 = "INSERT INTO okp_racing_stats (name, char_id, avatar, elo) VALUES (?, ?, ?, ?)"
  L9_2 = {}
  L10_2 = L4_2
  L11_2 = L2_2
  L12_2 = L6_2
  L13_2 = 1500
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L9_2[3] = L12_2
  L9_2[4] = L13_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L12_1
  L9_2 = L0_2
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
end
L18_1(L19_1, L20_1)
L18_1 = RegisterServerCallback
L19_1 = "racing:getProfile"
function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  if not A1_2 then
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
    if not L3_2 then
      L4_2 = false
      return L4_2
    end
    L4_2 = MySQL
    L4_2 = L4_2.prepare
    L4_2 = L4_2.await
    L5_2 = "SELECT name, avatar, earnings, races, wins, losses, pending_balance FROM okp_racing_stats WHERE char_id = ?"
    L6_2 = {}
    L7_2 = L3_2
    L6_2[1] = L7_2
    return L4_2(L5_2, L6_2)
  end
  L2_2 = MySQL
  L2_2 = L2_2.prepare
  L2_2 = L2_2.await
  L3_2 = "SELECT name, avatar, earnings, races, wins, losses FROM okp_racing_stats WHERE id = ?"
  L4_2 = {}
  L5_2 = A1_2
  L4_2[1] = L5_2
  return L2_2(L3_2, L4_2)
end
L18_1(L19_1, L20_1)
L18_1 = RegisterServerCallback
L19_1 = "racing:getHistory"
function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L11_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = MySQL
  L2_2 = L2_2.query
  L2_2 = L2_2.await
  L3_2 = "SELECT u.id, u.name, u.avatar, p.time, r.* FROM okp_racing_participants p LEFT JOIN okp_racing_races r ON p.raceId = r.id LEFT JOIN okp_racing_stats u ON p.userId = u.id WHERE u.id = ?"
  L4_2 = {}
  L5_2 = L1_2
  L4_2[1] = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
  for L8_2, L9_2 in L4_2, L5_2, L6_2, L7_2 do
    L10_2 = #L3_2
    L10_2 = L10_2 + 1
    L11_2 = {}
    L12_2 = L9_2.winner_id
    L12_2 = L12_2 == L1_2
    L11_2.won = L12_2
    L12_2 = L9_2.time
    L11_2.personal_time = L12_2
    L11_2.zone_label = ""
    L12_2 = L9_2.zone_name
    L11_2.zone_name = L12_2
    L12_2 = L9_2.entry_fee
    L11_2.entry_fee = L12_2
    L12_2 = L9_2.type
    L11_2.type = L12_2
    L12_2 = L9_2.prize
    L11_2.prize = L12_2
    L12_2 = L9_2.winner_id
    L11_2.winner_id = L12_2
    L12_2 = L9_2.winner_name
    L11_2.winner_name = L12_2
    L12_2 = L9_2.winning_time
    L11_2.winning_time = L12_2
    L12_2 = json
    L12_2 = L12_2.decode
    L13_2 = L9_2.participants
    L12_2 = L12_2(L13_2)
    L11_2.participants = L12_2
    L12_2 = L9_2.created_at
    L11_2.created_at = L12_2
    L3_2[L10_2] = L11_2
  end
  return L3_2
end
L18_1(L19_1, L20_1)
L18_1 = RegisterServerCallback
L19_1 = "racing:getLeaderboard"
function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = MySQL
  L1_2 = L1_2.query
  L1_2 = L1_2.await
  L2_2 = "SELECT id, name, avatar, wins, losses, elo FROM okp_racing_stats ORDER BY elo DESC LIMIT %s"
  L3_2 = L2_2
  L2_2 = L2_2.format
  L4_2 = Config
  L4_2 = L4_2.Racing
  L4_2 = L4_2.leaderboard_limit
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  return L1_2(L2_2, L3_2, L4_2)
end
L18_1(L19_1, L20_1)
L18_1 = RegisterNetEventOK
L19_1 = "racing:createRoute"
function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L1_1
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
  if not L2_2 or not L3_2 then
    return
  end
  L4_2 = L11_1
  L5_2 = L1_2
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L5_2 = MySQL
  L5_2 = L5_2.insert
  L5_2 = L5_2.await
  L6_2 = "INSERT INTO okp_racing_routes (title, zone_name, checkpoints, creator_id) VALUES (?, ?, ?, ?)"
  L7_2 = {}
  L8_2 = A0_2.title
  L9_2 = A0_2.zone_name
  L10_2 = json
  L10_2 = L10_2.encode
  L11_2 = A0_2.coords
  L10_2 = L10_2(L11_2)
  L11_2 = L4_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L7_2[3] = L10_2
  L7_2[4] = L11_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    return
  end
  L6_2 = notifyDI
  L7_2 = L1_2
  L8_2 = {}
  L8_2.app = "racing"
  L8_2.title = "Success"
  L8_2.text = "Route created"
  L8_2.duration = 4000
  L6_2(L7_2, L8_2)
end
L18_1(L19_1, L20_1)
L18_1 = RegisterServerCallback
L19_1 = "racing:getRoutes"
function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L11_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = {}
    return L2_2
  end
  L2_2 = MySQL
  L2_2 = L2_2.query
  L2_2 = L2_2.await
  L3_2 = "SELECT id, title, zone_name, checkpoints FROM okp_racing_routes WHERE creator_id = ?"
  L4_2 = {}
  L5_2 = L1_2
  L4_2[1] = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = json
    L9_2 = L9_2.decode
    L10_2 = L8_2.checkpoints
    L9_2 = L9_2(L10_2)
    L8_2.checkpoints = L9_2
  end
  return L2_2
end
L18_1(L19_1, L20_1)
function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = L11_1
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = L5_1
  L3_2 = L3_2[A1_2]
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = L3_2.state
  L5_2 = raceStates
  L5_2 = L5_2.waiting
  if L4_2 ~= L5_2 then
    L4_2 = L3_2.state
    L5_2 = raceStates
    L5_2 = L5_2.none
    if L4_2 ~= L5_2 then
      L4_2 = notifyDI
      L5_2 = A0_2
      L6_2 = {}
      L6_2.app = "racing"
      L7_2 = Locales
      L7_2 = L7_2.failed_to_join
      L6_2.title = L7_2
      L7_2 = Locales
      L7_2 = L7_2.cant_join_right_now
      L6_2.text = L7_2
      L6_2.duration = 4000
      L4_2(L5_2, L6_2)
      L4_2 = false
      return L4_2
    end
  end
  L4_2 = L3_2.participants
  L4_2 = #L4_2
  L5_2 = Config
  L5_2 = L5_2.Racing
  L5_2 = L5_2.public_races
  L5_2 = L5_2.maximum_players
  if L4_2 >= L5_2 then
    L4_2 = notifyDI
    L5_2 = A0_2
    L6_2 = {}
    L6_2.app = "racing"
    L7_2 = Locales
    L7_2 = L7_2.failed_to_join
    L6_2.title = L7_2
    L7_2 = Locales
    L7_2 = L7_2.race_is_full
    L6_2.text = L7_2
    L6_2.duration = 4000
    L4_2(L5_2, L6_2)
    L4_2 = false
    return L4_2
  end
  L4_2 = L9_1
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = notifyDI
    L6_2 = A0_2
    L7_2 = {}
    L7_2.app = "racing"
    L8_2 = Locales
    L8_2 = L8_2.error
    L7_2.title = L8_2
    L8_2 = Locales
    L8_2 = L8_2.cant_join_right_now
    L7_2.text = L8_2
    L7_2.duration = 4000
    L5_2(L6_2, L7_2)
    L5_2 = false
    return L5_2
  end
  L5_2 = GetPlayerPed
  L6_2 = A0_2
  L5_2 = L5_2(L6_2)
  L6_2 = GetEntityCoords
  L7_2 = L5_2
  L6_2 = L6_2(L7_2)
  L7_2 = GetVehiclePedIsIn
  L8_2 = L5_2
  L9_2 = false
  L7_2 = L7_2(L8_2, L9_2)
  if 0 ~= L7_2 then
    L8_2 = GetPedInVehicleSeat
    L9_2 = L7_2
    L10_2 = -1
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 == L5_2 then
      goto lbl_111
    end
  end
  L8_2 = notifyDI
  L9_2 = A0_2
  L10_2 = {}
  L10_2.app = "racing"
  L11_2 = Locales
  L11_2 = L11_2.error
  L10_2.title = L11_2
  L11_2 = Locales
  L11_2 = L11_2.you_need_to_be_driving_a_vehicle
  L10_2.text = L11_2
  L10_2.duration = 4000
  L8_2(L9_2, L10_2)
  L8_2 = false
  do return L8_2 end
  ::lbl_111::
  if "public" == A1_2 then
    L8_2 = L3_2.checkpoints
    L8_2 = L8_2[1]
    L8_2 = L6_2 - L8_2
    L8_2 = #L8_2
    L9_2 = Config
    L9_2 = L9_2.Racing
    L9_2 = L9_2.minimum_distance_to_join_race
    if L8_2 > L9_2 then
      L8_2 = notifyDI
      L9_2 = A0_2
      L10_2 = {}
      L10_2.app = "racing"
      L11_2 = Locales
      L11_2 = L11_2.too_faraway
      L10_2.title = L11_2
      L11_2 = Locales
      L11_2 = L11_2.check_your_gps
      L10_2.text = L11_2
      L10_2.duration = 4000
      L8_2(L9_2, L10_2)
      L8_2 = L0_1
      L9_2 = "racing:setWaypoint"
      L10_2 = A0_2
      L11_2 = L3_2.checkpoints
      L11_2 = L11_2[1]
      L8_2(L9_2, L10_2, L11_2)
      L8_2 = false
      return L8_2
    end
  end
  L8_2 = Utils
  L9_2 = L8_2
  L8_2 = L8_2.getPlayerObject
  L10_2 = A0_2
  L8_2 = L8_2(L9_2, L10_2)
  if not L8_2 then
    L9_2 = false
    return L9_2
  end
  L9_2 = Utils
  L10_2 = L9_2
  L9_2 = L9_2.getCharacterId
  L11_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = Utils
  L11_2 = L10_2
  L10_2 = L10_2.getAccountMoney
  L12_2 = "bank"
  L13_2 = L8_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  if not L10_2 then
    L10_2 = 0
  end
  if "public" ~= A1_2 then
    L11_2 = L3_2.entry_fee
    if L11_2 > 0 then
      L11_2 = L3_2.entry_fee
      if L10_2 < L11_2 then
        L11_2 = notifyDI
        L12_2 = A0_2
        L13_2 = {}
        L13_2.app = "racing"
        L14_2 = Locales
        L14_2 = L14_2.error
        L13_2.title = L14_2
        L14_2 = Locales
        L14_2 = L14_2.not_enough_money
        L13_2.text = L14_2
        L13_2.duration = 4000
        L11_2(L12_2, L13_2)
        L11_2 = false
        return L11_2
      end
      L11_2 = Utils
      L12_2 = L11_2
      L11_2 = L11_2.removeAccountMoney
      L13_2 = "bank"
      L14_2 = L3_2.entry_fee
      L15_2 = L8_2
      L11_2(L12_2, L13_2, L14_2, L15_2)
    end
  end
  if not L9_2 then
    L11_2 = false
    return L11_2
  end
  L11_2 = MySQL
  L11_2 = L11_2.prepare
  L11_2 = L11_2.await
  L12_2 = "SELECT id, avatar, name, elo FROM okp_racing_stats WHERE char_id = ? LIMIT 1"
  L13_2 = {}
  L14_2 = L9_2
  L13_2[1] = L14_2
  L11_2 = L11_2(L12_2, L13_2)
  if not L11_2 then
    L12_2 = false
    return L12_2
  end
  L12_2 = table
  L12_2 = L12_2.insert
  L13_2 = L3_2.participants
  L14_2 = {}
  L14_2.source = A0_2
  L15_2 = L11_2.avatar
  L14_2.avatar = L15_2
  L15_2 = L11_2.name
  L14_2.name = L15_2
  L15_2 = L11_2.elo
  L14_2.elo = L15_2
  L14_2.userId = L2_2
  L14_2.checkpoints = 0
  L14_2.finished = false
  L14_2.finishTime = 0
  L12_2(L13_2, L14_2)
  L12_2 = L10_1
  L13_2 = A0_2
  L14_2 = A1_2
  L12_2(L13_2, L14_2)
  L12_2 = L3_2.state
  L13_2 = raceStates
  L13_2 = L13_2.none
  if L12_2 == L13_2 then
    L12_2 = raceStates
    L12_2 = L12_2.waiting
    L3_2.state = L12_2
  end
  if "public" == A1_2 then
    L12_2 = L3_2.state
    L13_2 = raceStates
    L13_2 = L13_2.waiting
    if L12_2 == L13_2 then
      L12_2 = L3_2.participants
      L12_2 = #L12_2
      L13_2 = Config
      L13_2 = L13_2.Racing
      L13_2 = L13_2.public_races
      L13_2 = L13_2.minimum_players
      if L12_2 >= L13_2 then
        L12_2 = raceStates
        L12_2 = L12_2.starting
        L3_2.state = L12_2
        L12_2 = os
        L12_2 = L12_2.time
        L12_2 = L12_2()
        L12_2 = L12_2 * 1000
        L13_2 = L3_1
        L12_2 = L12_2 + L13_2
        L3_2.startTimestamp = L12_2
        L12_2 = SetTimeout
        L13_2 = L4_1
        function L14_2()
          local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
          L0_3 = L3_2
          if L0_3 then
            L0_3 = L3_2.state
            L0_3 = not L0_3
            L1_3 = raceStates
            L1_3 = L1_3.starting
            if L0_3 ~= L1_3 then
              goto lbl_11
            end
          end
          do return end
          ::lbl_11::
          L0_3 = ipairs
          L1_3 = L3_2.participants
          L0_3, L1_3, L2_3, L3_3 = L0_3(L1_3)
          for L4_3, L5_3 in L0_3, L1_3, L2_3, L3_3 do
            L6_3 = notifyDI
            L7_3 = L5_3.source
            L8_3 = {}
            L8_3.app = "racing"
            L8_3.duration = 5000
            L9_3 = Locales
            L9_3 = L9_3.get_ready
            L8_3.title = L9_3
            L9_3 = Locales
            L9_3 = L9_3.race_is_about_to_start
            L8_3.text = L9_3
            L6_3(L7_3, L8_3)
          end
        end
        L12_2(L13_2, L14_2)
        L12_2 = SetTimeout
        L13_2 = L3_1
        function L14_2()
          local L0_3, L1_3
          L0_3 = L3_2
          if L0_3 then
            L0_3 = L0_3.state
          end
          L1_3 = raceStates
          L1_3 = L1_3.starting
          if L0_3 == L1_3 then
            L0_3 = L17_1
            L1_3 = "public"
            L0_3(L1_3)
          end
        end
        L12_2(L13_2, L14_2)
      end
    end
  end
  L12_2 = CreateThread
  function L13_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L0_3 = ipairs
    L1_3 = L3_2.participants
    L0_3, L1_3, L2_3, L3_3 = L0_3(L1_3)
    for L4_3, L5_3 in L0_3, L1_3, L2_3, L3_3 do
      L6_3 = L0_1
      L7_3 = "racing:updateRaceData"
      L8_3 = L5_3.source
      L9_3 = L3_2
      L6_3(L7_3, L8_3, L9_3)
    end
  end
  L12_2(L13_2)
  L12_2 = {}
  L13_2 = L3_2.state
  L12_2.state = L13_2
  L12_2.id = A1_2
  L13_2 = L3_2.participants
  L12_2.participants = L13_2
  L13_2 = L3_2.checkpoints
  L12_2.checkpoints = L13_2
  L13_2 = L3_2.laps
  L12_2.laps = L13_2
  return L12_2
end
L19_1 = RegisterServerCallback
L20_1 = "racing:joinPublicRace"
function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L18_1
  L2_2 = A0_2
  L3_2 = "public"
  return L1_2(L2_2, L3_2)
end
L19_1(L20_1, L21_1)
L19_1 = RegisterServerCallback
L20_1 = "racing:joinPrivateRace"
function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L18_1
  L3_2 = A0_2
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end
L19_1(L20_1, L21_1)
L19_1 = RegisterServerCallback
L20_1 = "racing:createPrivateRace"
function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.getPlayerObject
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = L11_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = L6_1
  L4_2 = L4_2()
  L5_2 = type
  L6_2 = A1_2.entryFee
  L5_2 = L5_2(L6_2)
  if "number" ~= L5_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = A1_2.entryFee
  if L5_2 > 0 then
    L5_2 = MySQL
    L5_2 = L5_2.prepare
    L5_2 = L5_2.await
    L6_2 = "SELECT pending_balance FROM okp_racing_stats WHERE id = ?"
    L7_2 = {}
    L8_2 = L3_2
    L7_2[1] = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = A1_2.entryFee
    if L5_2 < L6_2 then
      L6_2 = Utils
      L7_2 = L6_2
      L6_2 = L6_2.getAccountMoney
      L8_2 = Config
      L8_2 = L8_2.Racing
      L8_2 = L8_2.account_name
      L9_2 = L2_2
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      L7_2 = A1_2.entryFee
      if L6_2 < L7_2 then
        L7_2 = notifyDI
        L8_2 = A0_2
        L9_2 = {}
        L9_2.app = "racing"
        L9_2.title = "Error"
        L9_2.text = "Not enough money"
        L9_2.duration = 4000
        L7_2(L8_2, L9_2)
        L7_2 = false
        return L7_2
      end
      L7_2 = Utils
      L8_2 = L7_2
      L7_2 = L7_2.removeAccountMoney
      L9_2 = Config
      L9_2 = L9_2.Racing
      L9_2 = L9_2.account_name
      L10_2 = A1_2.entryFee
      L11_2 = L2_2
      L7_2(L8_2, L9_2, L10_2, L11_2)
      L7_2 = MySQL
      L7_2 = L7_2.update
      L7_2 = L7_2.await
      L8_2 = "UPDATE okp_racing_stats SET pending_balance = pending_balance + ? WHERE id = ?"
      L9_2 = {}
      L10_2 = A1_2.entryFee
      L11_2 = L3_2
      L9_2[1] = L10_2
      L9_2[2] = L11_2
      L7_2(L8_2, L9_2)
    end
  end
  L5_2 = MySQL
  L5_2 = L5_2.prepare
  L5_2 = L5_2.await
  L6_2 = [[
    SELECT
      u.*,
      r.*
    FROM
      okp_racing_stats u
    CROSS JOIN
      okp_racing_routes r
    WHERE
      u.id = ? AND r.id = ?
    LIMIT 1
  ]]
  L7_2 = {}
  L8_2 = L3_2
  L9_2 = A1_2.routeId
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L6_2 = false
    return L6_2
  end
  L6_2 = {}
  L7_2 = ipairs
  L8_2 = json
  L8_2 = L8_2.decode
  L9_2 = L5_2.checkpoints
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L8_2(L9_2)
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  for L11_2, L12_2 in L7_2, L8_2, L9_2, L10_2 do
    L13_2 = #L6_2
    L13_2 = L13_2 + 1
    L14_2 = vector3
    L15_2 = L12_2.x
    L16_2 = L12_2.y
    L17_2 = L12_2.z
    L14_2 = L14_2(L15_2, L16_2, L17_2)
    L6_2[L13_2] = L14_2
  end
  L7_2 = {}
  L8_2 = {}
  L8_2.source = A0_2
  L9_2 = L5_2.avatar
  L8_2.avatar = L9_2
  L9_2 = L5_2.name
  L8_2.name = L9_2
  L8_2.userId = L3_2
  L9_2 = L5_2.elo
  L8_2.elo = L9_2
  L8_2.checkpoints = 0
  L8_2.finished = false
  L7_2[1] = L8_2
  L8_2 = L5_1
  L9_2 = {}
  L9_2.creator = A0_2
  L10_2 = {}
  L9_2.abandoned = L10_2
  L9_2.prize = 0
  L10_2 = A1_2.entryFee
  L9_2.entry_fee = L10_2
  L9_2.zone_name = ""
  L9_2.type = "private"
  L9_2.checkpoints = L6_2
  L10_2 = raceStates
  L10_2 = L10_2.waiting
  L9_2.state = L10_2
  L9_2.endingTimeout = 0
  L10_2 = A1_2.laps
  L9_2.laps = L10_2
  L9_2.participants = L7_2
  L8_2[L4_2] = L9_2
  L8_2 = L10_1
  L9_2 = A0_2
  L10_2 = L4_2
  L8_2(L9_2, L10_2)
  L8_2 = {}
  L9_2 = raceStates
  L9_2 = L9_2.waiting
  L8_2.state = L9_2
  L8_2.id = L4_2
  L8_2.participants = L7_2
  L8_2.checkpoints = L6_2
  return L8_2
end
L19_1(L20_1, L21_1)
L19_1 = RegisterNetEventOK
L20_1 = "racing:startRace"
function L21_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L0_2 = L1_1
  L1_2 = source
  L0_2 = L0_2(L1_2)
  L1_2 = L9_1
  L2_2 = L0_2
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = L5_1
    L2_2 = L2_2[L1_2]
  end
  if not L2_2 then
    L3_2 = L10_1
    L4_2 = L0_2
    L5_2 = nil
    L3_2(L4_2, L5_2)
    L3_2 = notifyDI
    L4_2 = L0_2
    L5_2 = {}
    L5_2.app = "racing"
    L5_2.duration = 4000
    L6_2 = Locales
    L6_2 = L6_2.error
    L5_2.title = L6_2
    L6_2 = Locales
    L6_2 = L6_2.race_doesnt_exist
    L5_2.text = L6_2
    L3_2(L4_2, L5_2)
    return
  end
  L3_2 = L2_2.creator
  L3_2 = not L3_2
  if L3_2 == L0_2 then
    L3_2 = DropPlayer
    L4_2 = tostring
    L5_2 = L0_2
    L4_2 = L4_2(L5_2)
    L5_2 = "EXECUTED_EVENT_WITHOUT_PERMISSION"
    L3_2(L4_2, L5_2)
    return
  end
  L3_2 = L2_2.participants
  L3_2 = #L3_2
  if L3_2 < 2 then
    L3_2 = notifyDI
    L4_2 = L0_2
    L5_2 = {}
    L5_2.app = "racing"
    L5_2.duration = 4000
    L6_2 = Locales
    L6_2 = L6_2.error
    L5_2.title = L6_2
    L6_2 = Locales
    L6_2 = L6_2.not_enough_participants
    L5_2.text = L6_2
    L3_2(L4_2, L5_2)
    return
  end
  L3_2 = raceStates
  L3_2 = L3_2.active
  L2_2.state = L3_2
  L3_2 = L17_1
  L4_2 = L1_2
  L3_2(L4_2)
end
L19_1(L20_1, L21_1)
L19_1 = RegisterNetEventOK
L20_1 = "racing:crossCheckPoint"
function L21_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L0_2 = GetGameTimer
  L0_2 = L0_2()
  L1_2 = L11_1
  L2_2 = source
  L1_2 = L1_2(L2_2)
  L2_2 = L9_1
  L3_2 = source
  L2_2 = L2_2(L3_2)
  L3_2 = L1_1
  L4_2 = source
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2 or L4_2
  if L2_2 then
    L4_2 = L5_1
    L4_2 = L4_2[L2_2]
  end
  if not L1_2 or not L4_2 then
    return
  end
  L5_2 = L4_2.checkpoints
  L5_2 = #L5_2
  L6_2 = L4_2.laps
  L5_2 = L5_2 * L6_2
  L6_2 = Player
  L7_2 = L3_2
  L6_2 = L6_2(L7_2)
  L6_2 = L6_2.state
  L6_2 = L6_2["okokPhone:racing:totalCheckpoints"]
  if not L6_2 then
    L6_2 = 0
  end
  L6_2 = L6_2 + 1
  L7_2 = Player
  L8_2 = L3_2
  L7_2 = L7_2(L8_2)
  L7_2 = L7_2.state
  L8_2 = L7_2
  L7_2 = L7_2.set
  L9_2 = "okokPhone:racing:totalCheckpoints"
  L10_2 = L6_2
  L11_2 = true
  L7_2(L8_2, L9_2, L10_2, L11_2)
  if L6_2 == L5_2 then
    L7_2 = L4_2.startTime
    L7_2 = L0_2 - L7_2
    L8_2 = ipairs
    L9_2 = L4_2.participants
    L8_2, L9_2, L10_2, L11_2 = L8_2(L9_2)
    for L12_2, L13_2 in L8_2, L9_2, L10_2, L11_2 do
      L14_2 = L13_2.source
      if L14_2 == L3_2 then
        L13_2.finished = true
      end
    end
    L8_2 = L4_2.winner
    if L8_2 then
      L8_2 = notifyDI
      L9_2 = L3_2
      L10_2 = {}
      L10_2.app = "racing"
      L10_2.title = "You finished the race"
      L11_2 = "Time: %s seconds"
      L12_2 = L11_2
      L11_2 = L11_2.format
      L13_2 = msToString
      L14_2 = L7_2
      L13_2, L14_2 = L13_2(L14_2)
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L10_2.text = L11_2
      L10_2.duration = 5000
      L8_2(L9_2, L10_2)
      L8_2 = L0_1
      L9_2 = "racing:completed"
      L10_2 = L3_2
      L8_2(L9_2, L10_2)
      return
    end
    L8_2 = {}
    L8_2.userId = L1_2
    L8_2.finishTime = L7_2
    L4_2.winner = L8_2
    L8_2 = raceStates
    L8_2 = L8_2.ending
    L4_2.state = L8_2
    L8_2 = L5_1
    L8_2 = L8_2[L2_2]
    L9_2 = SetTimeout
    L10_2 = L2_1
    function L11_2()
      local L0_3, L1_3
      L1_3 = L2_2
      L0_3 = L5_1
      L0_3 = L0_3[L1_3]
      if not L0_3 then
        return
      end
      L0_3 = L16_1
      L1_3 = L2_2
      L0_3(L1_3)
    end
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.endingTimer = L9_2
    L8_2 = CreateThread
    function L9_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
      L0_3 = ipairs
      L1_3 = L4_2.participants
      L0_3, L1_3, L2_3, L3_3 = L0_3(L1_3)
      for L4_3, L5_3 in L0_3, L1_3, L2_3, L3_3 do
        L6_3 = L5_3.source
        L7_3 = L3_2
        if L6_3 ~= L7_3 then
          L6_3 = notifyDI
          L7_3 = L5_3.source
          L8_3 = {}
          L8_3.app = "racing"
          L9_3 = Locales
          L9_3 = L9_3.race_is_ending
          L8_3.title = L9_3
          L9_3 = Locales
          L9_3 = L9_3.race_ends_in_seconds
          L10_3 = L9_3
          L9_3 = L9_3.format
          L11_3 = Config
          L11_3 = L11_3.Racing
          L11_3 = L11_3.finish_timeout
          L9_3 = L9_3(L10_3, L11_3)
          L8_3.text = L9_3
          L8_3.duration = 5000
          L6_3(L7_3, L8_3)
          L6_3 = L0_1
          L7_3 = "racing:raceEnding"
          L8_3 = L5_3.source
          L6_3(L7_3, L8_3)
        else
          L6_3 = notifyDI
          L7_3 = L5_3.source
          L8_3 = {}
          L8_3.app = "racing"
          L8_3.title = "You finished the race"
          L9_3 = "%s: %s"
          L10_3 = L9_3
          L9_3 = L9_3.format
          L11_3 = Locales
          L11_3 = L11_3.time
          L12_3 = msToString
          L13_3 = L7_2
          L12_3, L13_3 = L12_3(L13_3)
          L9_3 = L9_3(L10_3, L11_3, L12_3, L13_3)
          L8_3.text = L9_3
          L8_3.duration = 5000
          L6_3(L7_3, L8_3)
          L6_3 = L0_1
          L7_3 = "racing:completed"
          L8_3 = L5_3.source
          L6_3(L7_3, L8_3)
        end
      end
    end
    L8_2(L9_2)
  end
end
L19_1(L20_1, L21_1)
function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2 or nil
  if A1_2 then
    L2_2 = L5_1
    L2_2 = L2_2[A1_2]
  end
  L3_2 = L11_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  if not L2_2 or not L3_2 then
    L4_2 = L10_1
    L5_2 = A0_2
    L6_2 = nil
    L4_2(L5_2, L6_2)
    L4_2 = true
    return L4_2
  end
  L4_2 = L2_2.state
  L5_2 = raceStates
  L5_2 = L5_2.finished
  if L4_2 == L5_2 then
    L4_2 = notifyDI
    L5_2 = A0_2
    L6_2 = {}
    L6_2.app = "racing"
    L6_2.title = "Error"
    L7_2 = Locales
    L7_2 = L7_2.you_cant_do_that_right_now
    L6_2.text = L7_2
    L6_2.duration = 4000
    L4_2(L5_2, L6_2)
    L4_2 = false
    return L4_2
  end
  L4_2 = ipairs
  L5_2 = L2_2.participants
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
  for L8_2, L9_2 in L4_2, L5_2, L6_2, L7_2 do
    L10_2 = L9_2.source
    if L10_2 == A0_2 then
      L10_2 = L9_2.finished
      if L10_2 then
        L10_2 = notifyDI
        L11_2 = A0_2
        L12_2 = {}
        L12_2.app = "racing"
        L12_2.title = "Error"
        L13_2 = Locales
        L13_2 = L13_2.you_cant_do_that_right_now
        L12_2.text = L13_2
        L12_2.duration = 4000
        L10_2(L11_2, L12_2)
        L10_2 = false
        return L10_2
      end
    end
  end
  L4_2 = L2_2.state
  L5_2 = raceStates
  L5_2 = L5_2.active
  if L4_2 ~= L5_2 then
    L4_2 = L2_2.state
    L5_2 = raceStates
    L5_2 = L5_2.ending
    if L4_2 ~= L5_2 then
      L4_2 = L8_1
      L5_2 = L2_2
      L6_2 = A0_2
      L4_2(L5_2, L6_2)
      if "public" ~= A1_2 then
        L4_2 = L2_2.entry_fee
        if L4_2 > 0 then
          L4_2 = MySQL
          L4_2 = L4_2.prepare
          L4_2 = L4_2.await
          L5_2 = "UPDATE okp_racing_stats SET pending_balance = pending_balance + ? WHERE id = ?"
          L6_2 = {}
          L7_2 = L2_2.entry_fee
          L8_2 = L3_2
          L6_2[1] = L7_2
          L6_2[2] = L8_2
          L4_2(L5_2, L6_2)
        end
      end
  end
  else
    L4_2 = L2_2.abandoned
    L5_2 = L2_2.abandoned
    L5_2 = #L5_2
    L5_2 = L5_2 + 1
    L6_2 = L8_1
    L7_2 = L2_2
    L8_2 = A0_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2[L5_2] = L6_2
  end
  L4_2 = L10_1
  L5_2 = A0_2
  L6_2 = nil
  L4_2(L5_2, L6_2)
  if "public" == A1_2 then
    L4_2 = penalizeAbandonedPlayer
    L5_2 = L3_2
    L4_2(L5_2)
    L4_2 = L2_2.state
    L5_2 = raceStates
    L5_2 = L5_2.starting
    if L4_2 == L5_2 then
      L4_2 = raceStates
      L4_2 = L4_2.waiting
      L2_2.state = L4_2
    else
      L4_2 = L7_1
      L5_2 = L2_2.state
      L4_2 = L4_2(L5_2)
      if L4_2 then
        L4_2 = L2_2.participants
        L4_2 = #L4_2
        L5_2 = Config
        L5_2 = L5_2.Racing
        L5_2 = L5_2.public_races
        L5_2 = L5_2.minimum_players
        if L4_2 < L5_2 then
          L4_2 = L16_1
          L5_2 = A1_2
          L4_2(L5_2)
        end
      end
    end
  end
  L4_2 = CreateThread
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L0_3 = ipairs
    L1_3 = L2_2.participants
    L0_3, L1_3, L2_3, L3_3 = L0_3(L1_3)
    for L4_3, L5_3 in L0_3, L1_3, L2_3, L3_3 do
      L6_3 = L0_1
      L7_3 = "racing:playerLeft"
      L8_3 = L5_3.source
      L9_3 = A0_2
      L10_3 = L2_2.state
      L6_3(L7_3, L8_3, L9_3, L10_3)
    end
  end
  L4_2(L5_2)
  L4_2 = true
  return L4_2
end
L20_1 = RegisterServerCallback
L21_1 = "racing:abandonRace"
function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L9_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = L19_1
  L3_2 = A0_2
  L4_2 = L1_2
  return L2_2(L3_2, L4_2)
end
L20_1(L21_1, L22_1)
L20_1 = AddEventHandler
L21_1 = "playerDropped"
function L22_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2
  L0_2 = L1_1
  L1_2 = source
  L0_2 = L0_2(L1_2)
  L1_2 = L9_1
  L2_2 = L0_2
  L1_2 = L1_2(L2_2)
  L2_2 = L19_1
  L3_2 = L0_2
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end
L20_1(L21_1, L22_1)
L20_1 = MySQL
L20_1 = L20_1.ready
function L21_1()
  local L0_2, L1_2
  L0_2 = L13_1
  L1_2 = false
  L0_2(L1_2)
end
L20_1(L21_1)
