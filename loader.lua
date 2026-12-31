-- Napoleon: tells players to verify their UID again on Discord. It only shows a dialog.
local DiscordLink = "https://discord.gg/jyetMv6hBr"

local uid = ""
pcall(function()
  local player = GetLocal()
  local id = tonumber(player.userid or player.userID or player.uid) or 0
  if id > 0 then uid = string.format("%.0f", id) end
end)

local lines = {
  "set_default_color|`o",
  "set_bg_color|20,10,10,230|",
  "set_border_color|160,25,25,255|",
  "add_label_with_icon|big|`wNapoleon `9Reverif UID``|left|758|",
  "add_spacer|small|",
  "add_textbox|`oNapoleon sudah pindah ke `2sistem baru`o. Script versi lama tidak bisa dipakai lagi.|",
  "add_textbox|`oSupaya aksesmu tetap aktif, `wverifikasi ulang UID `okamu di Discord.|",
  "add_spacer|small|",
  "add_textbox|`9Cara reverif:|",
  "add_textbox|`w1. `oMasuk ke Discord Napoleon.|",
  "add_textbox|`w2. `oBuka channel reverif, lalu tekan tombol `2Reverif UID`o.|",
  "add_textbox|`w3. `oMasukkan UID kamu" .. (uid ~= "" and ": `2" .. uid or "") .. "`o.|",
  "add_textbox|`w4. `oAmbil loader baru di Discord, lalu jalankan.|",
  "add_spacer|small|",
  "add_url_button|btn_discord|`cBuka Discord Napoleon|NOFLAGS|" .. DiscordLink .. "|Buka Discord Napoleon?|0|0|",
  "add_spacer|small|",
  "add_textbox|`7Ada kendala? Hubungi admin di Discord.|",
  "add_quick_exit|",
  "end_dialog|napoleon_reverif_notice|Tutup||",
}

local send = SendVariantList or SendVariant
if type(send) == "function" then
  pcall(send, { [0] = "OnDialogRequest", [1] = table.concat(lines, "\n") .. "\n" })
elseif type(LogToConsole) == "function" then
  LogToConsole("`4[Napoleon] `oSistem baru: verifikasi ulang UID kamu di Discord: `w" .. DiscordLink)
end
