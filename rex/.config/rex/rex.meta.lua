---@meta

---@alias rex.ActionName
---| 'session.switch'
---| 'client.tab.new'
---| 'client.tab.rename'
---| 'client.tab.next'
---| 'client.tab.previous'
---| 'client.tab.goto'
---| 'pane.split'
---| 'pane.focus'
---| 'pane.focus_next'
---| 'pane.zoom'
---| 'pane.close'
---| 'pane.resize'
---| 'pane.copy_mode.enter'
---| 'pane.send_key'
---| 'client.mode.enter'
---| 'client.sidebar.toggle'

---@class rex
---@field [string] any
rex = {}

---@param key string
---@param action rex.ActionName|fun(ctx: table, ev: table): boolean?
---@param args? table
function rex.bind(key, action, args) end

---@param key string|table
---@param target? rex.ActionName|function
---@return integer
function rex.unbind(key, target) end

---@param name string
---@param options? { exclusive?: boolean }
function rex.mode(name, options) end
