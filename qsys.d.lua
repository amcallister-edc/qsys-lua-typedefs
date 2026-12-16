---@meta

-- todo:
-- UdpSocket (https://help.qsys.com/q-sys_7.0/content/Control_Scripting/Using_Lua_in_Q-Sys/05_UDP_Socket.htm)

--------------------------------------------------
-- Text Controller Props

---Controls base class. Extend from here with `---@class Controls: ControlIO`
---@class ControlIO
---@field Inputs unknown
---@field Outputs unknown
---@field EventHandler fun(changedControl: _p_Control)

-- Control prototype
---@class _p_Control
---@field private __pControlBrand true
---@field EventHandler fun()
---@field Value number
---@field String string
---@field Boolean boolean
---@field RampTime integer
---@field IsInvisible boolean
---@field IsDisabled boolean
---@field IsIndeterminate boolean
---@field Color string Uses .NET string -> color conversion (https://help.qsys.com/Index.htm#Control_Scripting/Using_Lua_in_Q-Sys/Control_Aspects_Metadata.htm)
---@field Legend string
---@field CssClass string

---@class _p_ArrayableControl A control that is part of an array of controls
---@field private __pArrayableControlBrand true
---@field Index integer

---@class _p_ListControl A type of control that creates lists
---@field private __pListControlBrand true
---@field Choices string[]

---@class _p_RangeControl A control that accepts a range
---@field private __p_RangeControlBrand true
---@field Position number

---@class _p_2dControl A control that creates tables of values
---@field private __p_2dControlBrand true
---@field Values number[]
---@field Strings string[]

---@class _p_2dRangeControl A control that creates tables of ranges
---@field private __p_2dRangeControlBrand true
---@field Positions number[]

-- Control Archetypes
---@class Control_Textbox: _p_Control
---@field private __Control_TextboxBrand true
---@class Control_Text_Combobox: _p_Control, _p_ListControl
---@field private __Control_Text_ComboboxBrand true
---@class Control_Text_Listbox: _p_Control, _p_ListControl
---@field private __Control_Text_ListboxBrand true
---@class Control_Knob: _p_Control, _p_RangeControl
---@field private __Control_KnobBrand true
---@class Control_ButtonToggle: _p_Control
---@field private __Control_ButtonToggleBrand true

---@class Control_ButtonTrigger: _p_Control
---@field private __Control_ButtonTriggerBrand true
---@field Trigger fun(self: Control_ButtonTrigger)

---@generic T: _p_Control
---@class Control_Array<T>: { [integer]: T } An array of controls. Use whenever the "Count" property > 1
---@field private __Control_ArrayBrand true

--------------------------------------------------
--- Timer

---@class Timer
---@field New fun(): Timer
---@field EventHandler fun()
---@field Start fun(self: Timer, duration: number) Duration in seconds
---@field Stop fun(self: Timer)
---@field CallAfter fun(callback: function, delay: number)
Timer = {}

--------------------------------------------------
-- HttpClient

---@class HttpClient
---@field Download fun(opts: HttpQueryOpts) Identical to `HttpClient.Get`
---@field Upload fun(opts: HttpUploadOpts)
---@field CreateUrl fun(opts: HttpCreateUrlOpts): string
---@field EncodeParams fun(params: table<string, string>): string
---@field EncodeString fun(s: string): string
---@field DecodeString fun(s: string): string
---@field Get fun(opts: HttpQueryOpts) Identical to `HttpClient.Download`
---@field Put fun(opts: HttpMutationOpts)
---@field Post fun(opts: HttpMutationOpts)
---@field Patch fun(opts: HttpMutationOpts)
---@field Delete fun(opts: HttpQueryOpts)
HttpClient = {}

---@class HttpQueryOpts Options for get and delete methods (no data/request body)
---@field Url string
---@field Headers table<string, string>? 
---@field User string? 
---@field Password string? 
---@field Auth HttpAuthOpts? default 'any'
---@field Timeout number?
---@field EventHandler HttpEventHandler<HttpQueryOpts>

---@class HttpMutationOpts: HttpQueryOpts Options for post, patch, and put methods (includes request body)
---@field Data string
---@field EventHandler HttpEventHandler<HttpMutationOpts>

---@class HttpUploadOpts: HttpMutationOpts Options for upload method (allows specifying HTTP method)
---@field Method HttpUploadMethod

---@alias HttpCreateUrlOpts {
--- Host: string,
--- Path: string?,
--- Port: integer?,
--- Query: table<string, string>?,
---}

---@alias HttpEventHandler<T> fun(table: T, code: integer, data: string?, error: string?, headers: table<string, string>)
---@alias HttpAuthOpts 'any' | 'basic' | 'digest'
---@alias HttpUploadMethod 'POST' | 'PUT' | 'PATCH'

--------------------------------------------------
--- UdpSocket

---@class UdpSocket
---@field New fun(): UdpSocket
---@field Open fun(self: UdpSocket, ip: string?, port: integer?)
---@field Close fun(self: UdpSocket)
---@field Send fun(self: UdpSocket, ip: string, port: integer, data: string)
---@field JoinMulticast fun(self: UdpSocket, address: string, local_ip: string?)
---@field EventHandler fun(socket: UdpSocket, data: UdpDataPacket)
---@field Data fun(socket: UdpSocket, packet: UdpDataPacket)
UdpSocket = {}

---@alias UdpDataPacket { Address: string, Port: integer, Data: any }

--------------------------------------------------
-- TcpSocket

---@class TcpSocket
---@field EOL TcpSocketEOLType
---@field Events TcpSocketEvents
---@field IsConnected boolean
---@field ReadTimeout number
---@field ReconnectTimeout number
---@field WriteTimeout number
---@field New fun(): TcpSocket
---@field Connect fun(self, ipAddress: string, port: string)
---@field Disconnect fun()
---@field EventHandler fun(sock: TcpSocket, evt: TcpSocketEvents, err: string?)
---@field ReadLine
---| fun(self: TcpSocket, EOL: TcpSocketEOL): string
---| fun(self: TcpSocket, EOL: TcpSocketEOLCustom, custom: string): string
---@field Write fun(data: unknown)
---@field Read fun(length: integer)
---@field Search fun(str: string, start_pos: integer?) start_pos defaults to 1
TcpSocket = {}

---@alias TcpSocketEvent
---| "Connected"
---| "Reconnect"
---| "Data"
---| "Closed"
---| "Error"
---| "Timeout"

---@class TcpSocketEvents
---@field Connected boolean
---@field Reconnect boolean
---@field Data boolean
---@field Closed boolean
---@field Error boolean
---@field Timeout boolean
local TcpSocketEvents = {}

-- EOL
-- in lieu of a proper enum type, I'm using so-called 'opaque' classes and inheritance

---@class TcpSocketEOLType
---@field Any TcpSocketEOLAny
---@field CrLf TcpSocketEOLCrLf
---@field CrLfStrict TcpSocketEOLCrLfStrict
---@field Lf TcpSocketEOLLf
---@field Null TcpSocketEOLNull
---@field Custom TcpSocketEOLCustom

---@class TcpSocketEOL
---@field private __tcpSocketEOLBrand true

---@class TcpSocketEOLAny: TcpSocketEOL
---@class TcpSocketEOLCrLf: TcpSocketEOL
---@class TcpSocketEOLCrLfStrict: TcpSocketEOL
---@class TcpSocketEOLLf: TcpSocketEOL
---@class TcpSocketEOLNull: TcpSocketEOL
---@class TcpSocketEOLCustom: TcpSocketEOL
