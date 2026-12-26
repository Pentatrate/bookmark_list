local function doBookmark(i, bookmark, count)
	if i ~= 1 then imgui.Separator() end

	local ctrlSelect = utilitools.files.ctrl_select.ctrlSelect
	local undo = utilitools.files.undo.undo

	imgui.ColorButton("##bookmarkList" .. i, imgui.ImVec4_Float(love.math.colorFromBytes(bookmark.event.r or 0, bookmark.event.g or 0, bookmark.event.b or 0, 255)), imgui.ImGuiColorEditFlags_NoAlpha, imgui.ImVec2_Float(20, 20))

	imgui.SameLine()

	local name = "Unnamed Bookmark"
	if bookmark.event.name and bookmark.event.name ~= "" then name = bookmark.event.name end
	name = name .. " (Time: " .. utilitools.number.round(bookmark.event.time, 1e3) .. ")"
	name = name .. "##bookmarkList" .. i

	if imgui.Selectable_Bool(name, count.index == i) then
		cs.editorBeat = bookmark.event.time
		ctrlSelect.noSelection()
		cs.selectedEvent = cs.level.events[undo.indexOf[bookmark.event]]
	end

	if bookmark.event.description and bookmark.event.description ~= "" then
		imgui.Indent()
		imgui.TextWrapped(bookmark.event.description)
		imgui.Unindent()
	end
end
local function doImgui()
	if not mod.config.bookmarkList then return end

	local easing = utilitools.files.ease_list.easing

	if not (easing.list.bookmark and easing.list.bookmark._ and easing.list.bookmark._._ and #easing.list.bookmark._._ > 0) then
		imgui.Text("No Bookmarks")
		return
	end

	local _, count = easing.getEase("bookmark", nil, cs.editorBeat)

	for i, bookmark in ipairs(easing.list.bookmark._._) do doBookmark(i, bookmark, count) end
end

return function(window_flag, inputFlag)
	if not mod.config.bookmarkList then return end

	helpers.SetNextWindowPos(750, 420, window_flag)
	helpers.SetNextWindowSize(200, 300, window_flag)

	mod.config.bookmarkList = imgui.Begin("Bookmarks", mod.config.bookmarkList, inputFlag)

	doImgui()

	imgui.End()
end