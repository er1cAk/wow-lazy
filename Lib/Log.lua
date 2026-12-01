-- Lib/Log.lua: chat output with the addon prefix, and per-module status reports.
--
-- Every module's apply(report) gets a report and tells it how things went:
--   report:Done("32 keys bound")            what was set up
--   report:Warn("not learned yet", lines)   set up, but something is missing; `lines` (optional)
--                                          are printed one per line under the status
--   report:Skip("no Edit Mode in client")   nothing to do here
--   report:Fail("couldn't read layout")     it went wrong (a Lua error is a Fail too)
-- /lazy prints one line per module, then a summary. /lazy log copies the full last report.
local _, ns = ...

ns.Log = {}

local COLOR = { ok = "ff33dd33", skip = "ff999999", warn = "ffffcc00", fail = "ffff4444" }
local LABEL = { ok = "ok", skip = "skipped", warn = "warning", fail = "FAILED" }
local RANK = { ok = 1, skip = 2, warn = 3, fail = 4 }
local CHAT_LIMIT = 220 -- longer notes are cut in chat; /lazy log has them in full
local DETAIL_LIMIT = 15 -- detail lines shown in chat; /lazy log has them all

function ns.Log.Print(msg)
  print("|cff66ccff" .. ns.ADDON .. ":|r " .. msg)
end

function ns.Log.NewReport(name)
  local r = { name = name, status = "ok", notes = {}, details = {} }
  local function add(status, text, lines)
    if RANK[status] > RANK[r.status] then r.status = status end
    if text and text ~= "" then r.notes[#r.notes + 1] = text end
    for _, line in ipairs(lines or {}) do r.details[#r.details + 1] = line end
  end
  function r:Done(text, lines) add("ok", text, lines) end
  function r:Skip(text, lines) add("skip", text, lines) end
  function r:Warn(text, lines) add("warn", text, lines) end
  function r:Fail(text, lines) add("fail", text, lines) end
  return r
end

local function plain(r)
  local text = r.name .. ": " .. LABEL[r.status]
  if #r.notes > 0 then text = text .. " - " .. table.concat(r.notes, "; ") end
  if #r.details > 0 then text = text .. ": " .. table.concat(r.details, ", ") end
  return text
end

-- One coloured chat line for a report.
function ns.Log.Status(r)
  local notes = table.concat(r.notes, "; ")
  if #notes > CHAT_LIMIT then notes = notes:sub(1, CHAT_LIMIT) .. "... (/lazy log)" end
  ns.Log.Print(string.format("%s |c%s%s|r%s", r.name, COLOR[r.status], LABEL[r.status],
    notes ~= "" and (" - " .. notes) or ""))
  for i, line in ipairs(r.details) do
    if i > DETAIL_LIMIT then print("    ... " .. (#r.details - DETAIL_LIMIT) .. " more (/lazy log)") break end
    print("    " .. line)
  end
end

local last = {}

-- Prints every report and a summary line, and keeps them for /lazy log.
function ns.Log.Summary(reports)
  last = reports
  local count = { ok = 0, skip = 0, warn = 0, fail = 0 }
  for _, r in ipairs(reports) do
    ns.Log.Status(r)
    count[r.status] = count[r.status] + 1
  end
  if #reports > 1 then
    ns.Log.Print(string.format("done: %d ok, %d warning, %d failed, %d skipped.", count.ok, count.warn, count.fail, count.skip))
  end
  if count.warn + count.fail > 0 then ns.Log.Print("/lazy log copies the full report.") end
end

-- Copy box with the full last report, to paste when something needs fixing.
function ns.Log.ShowLast()
  if #last == 0 then ns.Log.Print("nothing run yet. Type /lazy first.") return end
  local lines = {}
  for _, r in ipairs(last) do lines[#lines + 1] = plain(r) end
  ns.Copy.Show("Lazy report", table.concat(lines, " | "))
end
