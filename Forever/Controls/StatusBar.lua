local StatusBar = {}

local function layout_icon(control)
	local icon = control.icon
	if not icon or not icon:IsShown() then return end

	local vertical = control:GetOrientation() == "VERTICAL"
	local first = control.icon_position ~= control:GetReverseFill()
	local edge
	if vertical then
		edge = first and "BOTTOM" or "TOP"
	else
		edge = first and "LEFT" or "RIGHT"
	end

	local size = math.min(control:GetWidth(), control:GetHeight())
	icon:SetSize(size, size)
	icon:ClearAllPoints()
	icon:SetPoint(edge, control, edge)
end

function StatusBar:SetIcon(value)
	local secret = issecretvalue(value)
	if not secret and not issecretvalue(self.icon_path) and value == self.icon_path then
		return
	end

	self.icon_path = value
	if not secret and value == nil then
		if self.icon then
			self.icon:Hide()
			self.icon:SetTexture(nil)
		end
		return
	end

	if not self.icon then
		self.icon = self:CreateTexture(nil, "OVERLAY")
		self.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
	end
	self.icon:SetTexture(value)
	self.icon:Show()
	layout_icon(self)
end
function StatusBar:GetIcon()
	return self.icon_path
end

function StatusBar:SetIconPosition(value)
	if value == self.icon_position then
		return
	end

	self.icon_position = value
	layout_icon(self)
end
function StatusBar:GetIconPosition()
	return self.icon_position
end

function StatusBar:SetReverse(isReverseFill)
	if self.reverse == isReverseFill then
		return
	end

	self.reverse = isReverseFill
	self:SetReverseFill(isReverseFill)
	-- self:SetValue(self.value)
end
function StatusBar:GetReverse()
	return self:GetReverseFill()
end

function StatusBar:SetDeficit(deficit)
	if self.deficit == deficit then
		return
	end

	self.deficit = deficit
	-- self:SetValue(self.value)
end
function StatusBar:GetDeficit()
	return self.deficit
end

function StatusBar:SetBackgroundColor(r, g, b, a)
	self.bg:SetVertexColor(r or 0, g or 0, b or 0, a or 1)
end
function StatusBar:GetBackgroundColor()
	return self.bg:GetVertexColor()
end

-- The value may be secret, so Lua can't size the background itself. Anchor it
-- to the native fill texture's leading edge instead: the client resizes the
-- fill, and the background covers only the remaining (empty) part.
local function anchor_bg(control)
	local bg = control.bg
	local fill = control:GetStatusBarTexture()
	bg:ClearAllPoints()
	if not fill then
		bg:SetAllPoints(control)
		return
	end
	local vertical = control:GetOrientation() == "VERTICAL"
	local reverse = control:GetReverseFill()
	if vertical and not reverse then -- fills from the bottom
		bg:SetPoint("TOPLEFT", control, "TOPLEFT")
		bg:SetPoint("BOTTOMRIGHT", fill, "TOPRIGHT")
	elseif vertical then -- fills from the top
		bg:SetPoint("TOPLEFT", fill, "BOTTOMLEFT")
		bg:SetPoint("BOTTOMRIGHT", control, "BOTTOMRIGHT")
	elseif reverse then -- fills from the right
		bg:SetPoint("TOPLEFT", control, "TOPLEFT")
		bg:SetPoint("BOTTOMRIGHT", fill, "BOTTOMLEFT")
	else -- fills from the left
		bg:SetPoint("TOPLEFT", fill, "TOPRIGHT")
		bg:SetPoint("BOTTOMRIGHT", control, "BOTTOMRIGHT")
	end
end

PitBull4.Controls.MakeNewControlType("StatusBar", "StatusBar", function(control)
	-- onCreate
	control:EnableMouse(false)
	control:SetMinMaxValues(0, 1)

	local control_bg = PitBull4.Controls.MakeTexture(control, "BACKGROUND")
	control.bg = control_bg

	for k,v in pairs(StatusBar) do
		control[k] = v
	end

	anchor_bg(control)
	hooksecurefunc(control, "SetStatusBarTexture", anchor_bg)
	hooksecurefunc(control, "SetOrientation", anchor_bg)
	hooksecurefunc(control, "SetReverseFill", anchor_bg)
	hooksecurefunc(control, "SetOrientation", layout_icon)
	hooksecurefunc(control, "SetReverseFill", layout_icon)
	control:HookScript("OnSizeChanged", layout_icon)
end, function(control)
	-- onRetrieve
end, function(control)
	control:SetIcon(nil)
end)
