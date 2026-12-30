-- ============================================================
-- Plants vs. Zombies 2 - Speed Control Tool (GameGuardian)
-- Presets: 1x, 5x, 10x, 15x, 20x, 30x, 100x + Custom Speed
-- ============================================================

local SPEEDS = {
    { label = "1x  (Normal)",     value = 1 },
    { label = "5x  Speed",        value = 5 },
    { label = "10x Speed",        value = 10 },
    { label = "15x Speed",        value = 15 },
    { label = "20x Speed",        value = 20 },
    { label = "30x Speed",        value = 30 },
    { label = "100x Speed (Max)", value = 100 },
}

local currentSpeed = 1
local isRunning = true

-- Safely apply a speed multiplier via GameGuardian's speedhack
local function applySpeed(speed)
    if type(speed) ~= "number" or speed <= 0 then
        gg.toast("Invalid speed value")
        return false
    end

    local ok = gg.setSpeed(speed)
    if ok == true then
        currentSpeed = speed
        gg.toast(string.format("PvZ 2 Speed set to %gx", speed))
        return true
    else
        gg.alert(
            "Failed to set speed to " .. tostring(speed) .. "x.\n\n" ..
            "Details: " .. tostring(ok) .. "\n\n" ..
            "Make sure Plants vs. Zombies 2 is selected as the target process in GameGuardian."
        )
        return false
    end
end

-- Check that a target process (ideally PvZ 2 or a PvZ 2 mod) is attached
local function checkTargetProcess()
    local info = gg.getTargetInfo()
    if not info or not info.packageName then
        gg.alert("No game process is selected.\n\nPlease select Plants vs. Zombies 2 in GameGuardian and run the script again.")
        return false
    end

    local pkg = string.lower(info.packageName)
    if not string.find(pkg, "pvz2", 1, true) then
        local choice = gg.alert(
            "Selected app does not look like Plants vs. Zombies 2:\n" ..
            (info.label or "Unknown") .. " (" .. info.packageName .. ")\n\n" ..
            "Continue anyway?",
            "Continue",
            "Exit"
        )
        if choice ~= 1 then
            return false
        end
    end

    local active = gg.getSpeed()
    if type(active) == "number" and active > 0 then
        currentSpeed = active
    end
    return true
end

-- Prompt the user for any custom speed multiplier
local function promptCustomSpeed()
    local input = gg.prompt(
        { "Enter custom speed multiplier (e.g. 2, 50, 200):" },
        { tostring(currentSpeed) },
        { "number" }
    )
    if not input then
        return
    end

    local value = tonumber(input[1])
    if not value or value <= 0 then
        gg.toast("Please enter a number greater than 0")
        return
    end

    applySpeed(value)
end

-- Display the main floating speed menu
local function showMenu()
    local items = {}
    for i, entry in ipairs(SPEEDS) do
        local marker = (currentSpeed == entry.value) and "  [ACTIVE]" or ""
        items[i] = entry.label .. marker
    end

    local customIndex = #items + 1
    items[customIndex] = "Custom Speed..."

    local resetExitIndex = #items + 1
    items[resetExitIndex] = "Reset to 1x & Exit"

    local keepExitIndex = #items + 1
    items[keepExitIndex] = "Keep Current Speed & Exit"

    local title = string.format("PvZ 2 Speed Tool  |  Current: %gx", currentSpeed)
    local choice = gg.choice(items, nil, title)

    if not choice then
        -- User tapped outside / minimized the menu
        return
    end

    if choice >= 1 and choice <= #SPEEDS then
        applySpeed(SPEEDS[choice].value)
    elseif choice == customIndex then
        promptCustomSpeed()
    elseif choice == resetExitIndex then
        applySpeed(1)
        gg.toast("PvZ 2 Speed Tool exited (1x)")
        isRunning = false
    elseif choice == keepExitIndex then
        gg.toast(string.format("PvZ 2 Speed Tool exited (%gx)", currentSpeed))
        isRunning = false
    end
end

-- ============================================================
-- Entry Point
-- ============================================================
gg.setVisible(false)

if not checkTargetProcess() then
    os.exit()
end

-- Open the menu immediately on launch
showMenu()

-- Background loop: tap the floating GG icon anytime to reopen the menu
while isRunning do
    if gg.isVisible() then
        gg.setVisible(false)
        showMenu()
    end
    gg.sleep(100)
end

os.exit()
