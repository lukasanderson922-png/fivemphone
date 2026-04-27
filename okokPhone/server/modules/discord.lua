local L0_1, L1_1, L2_1, L3_1
L0_1 = {}
L0_1.Default = 0
L0_1.Aqua = 1752220
L0_1.DarkAqua = 1146986
L0_1.Green = 5763719
L0_1.DarkGreen = 2067276
L0_1.Blue = 3447003
L0_1.DarkBlue = 2123412
L0_1.Purple = 10181046
L0_1.DarkPurple = 7419530
L0_1.LuminousVividPink = 15277667
L0_1.DarkVividPink = 11342935
L0_1.Gold = 15844367
L0_1.DarkGold = 12745742
L0_1.Orange = 15105570
L0_1.DarkOrange = 11027200
L0_1.Red = 15548997
L0_1.DarkRed = 10038562
L0_1.Grey = 9807270
L0_1.DarkGrey = 9936031
L0_1.DarkerGrey = 8359053
L0_1.LightGrey = 12370112
L0_1.Navy = 3426654
L0_1.DarkNavy = 2899536
L0_1.Yellow = 16776960
L1_1 = math
L1_1 = L1_1.random
L2_1 = 0
L3_1 = 16777215
L1_1 = L1_1(L2_1, L3_1)
L0_1.Random = L1_1
L1_1 = LoadJson
L2_1 = "config.webhooks"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = L1_1.webhooks
L2_1.webhooks = L3_1
L3_1 = L1_1.settings
L2_1.settings = L3_1
discord = L2_1
L2_1 = discord
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = PerformHttpRequest
  L3_2 = A0_2
  function L4_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3
    L4_3 = Config
    L4_3 = L4_3.DEBUG
    if L4_3 then
      L4_3 = print
      L5_3 = "Discord Webhook Response: "
      L6_3 = A0_3
      L5_3 = L5_3 .. L6_3
      L4_3(L5_3)
    end
  end
  L5_2 = "POST"
  L6_2 = json
  L6_2 = L6_2.encode
  L7_2 = A1_2
  L6_2 = L6_2(L7_2)
  L7_2 = {}
  L7_2["Content-Type"] = "application/json"
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
end
L2_1.sendWebhook = L3_1
L2_1 = discord
function L3_1()
  local L0_2, L1_2
  L0_2 = os
  L0_2 = L0_2.date
  L1_2 = "!%Y-%m-%dT%H:%M:%SZ"
  return L0_2(L1_2)
end
L2_1.genTimestamp = L3_1
L2_1 = discord
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.webhooks
  L3_2 = A1_2.app
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    return
  end
  L3_2 = A0_2.sendWebhook
  L4_2 = L2_2
  L5_2 = {}
  L6_2 = A1_2.username
  L5_2.username = L6_2
  L6_2 = A1_2.avatar_url
  L5_2.avatar_url = L6_2
  L6_2 = {}
  L7_2 = A1_2.data
  L6_2[1] = L7_2
  L5_2.embeds = L6_2
  L3_2(L4_2, L5_2)
end
L2_1.sendAppHook = L3_1
