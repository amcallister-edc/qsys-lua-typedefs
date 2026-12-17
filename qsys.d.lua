---@meta

-- todo:
-- UdpSocket (https://help.qsys.com/q-sys_7.0/content/Control_Scripting/Using_Lua_in_Q-Sys/05_UDP_Socket.htm)

--------------------------------------------------
-- Text Controller Props

---## Controls IO
---Base class for `Controls`. Extend from here in your definition file.
---
---Example:
---```lua
------@class Controls: ControlIO
------@field Vol: Control_Knob
---Controls = {}
---```
---@class ControlIO
---Table representing a Control Script's input pins, used to access the properties and methods of controls wired to the control script.
---`EventHandler` is used to assign event handlers to inputs.
---@field Inputs ControlIOInput[]
---Table representing a Control Script's output pins, used to write values of controls wired to the control script. `.EventHandler` is used to assign event handlers to inputs.
---@field Outputs ControlIOOutput[]

---@class ControlIOInput
---@field private __controlIOInputBrand true
---Floating point value of control. If you pass in a Boolean, it is converted to either a 0 ( false ) or 1 ( true ).
---@field Value number
---Table of floating point values of controls. Only used when connected to controls that create tables of values such as the 2D panner, RTA - Band-Pass or Responsalyzer, Meters.
---@field Values number[]
---@field Position number
---@field String string
---@field Boolean boolean
---@field Index integer
---@field EventHandler fun(changedControl: _p_Control)

---@class ControlIOOutput
---@field private __controlIOOutputBrand true
---@field Value number floating point value of control
---@field Position number floating point position which goes from 0.0 -> 1.0
---@field String string string representation of control value
---@field RampTime number defaults to 0 seconds
---@field Index integer index of control
---@field Legend string string representing the Legend of a button or a fader.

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
--- ## ChannelGroup
--- Used when a Control Script is located inside a Channel Group. The .Index property is used to determine which Channel Group is currently selected.
---@class ChannelGroup
---Integer value, 1-n, indicates which channel of the Channel Group, 0 indicated not in Channel Group. If multiple groups are selected, the index of the first group is returned.
---@field Index integer
ChannelGroup = {}

--------------------------------------------------
--- ## Crypto
--- Use the Crypto commands to encode and decode ASCII text strings to and from Base64, as well as obtain CRC16, HMAC, and MD5 values for specified strings.
---@class Crypto
---@field Base64Encode fun(value: string, pad: boolean?): string Compute the Base64 of a specified string.
---@field Base64Decode fun(value: string): string Convert the Base64 of a specified value to a string.
---@field CRC16Compute fun(value: string): string Compute the CRC16 of a specified value.
---@field Cipher _CryptoCipherTable Table with values for supported ciphers.
---@field Decrypt fun(cipher: CryptoCipherAlgorithm, key: string, iv: string, cipher_text: string): string `iv` can be an empty string. `key` and `iv` must match the length of the cipher.
---@field Digest fun(algorithm: CryptoDigestAlgorithm, data: string): string Compute the message digest of specified data using a specified hashing algorithm.
---@field Encrypt fun(cipher: CryptoCipherAlgorithm, key: string, iv: string, message: string, padding: boolean?): string Block-based encryption. Will raise error on failure.<br />`iv` can be an empty string. `key` and `iv` must match the length of the cipher. Will raise an error on failure.
---@field GetRandomBytes fun(count: integer): string Create a series of random bytes.
---@field Hash _CryptoHashTable Table with values for supported hash functions. Not all hashes are necessarily supported in every function.
---@field HMAC fun(algorithm: CryptoHmacAlgorithm, key: string, data: string): string Compute the message authentication code of specified data using a specified hashing algorithm and key.
---@field MD5Compute fun(value: string): string Compute the MD5 hash of a specified value.
---@field PBKDF2 fun(password: string, salt: string, iterations: integer, keylen: integer, digest: CryptoHashAlgorithm): string Implementation of Password-Based Key Derivation Function 2. Will raise error on failure.
Crypto = {}

---@class _CryptoCipherTable
---@field AES_128_CBC AES_128_CBC
---@field AES_128_ECB AES_128_ECB
---@field AES_256_CBC AES_256_CBC
---@field AES_256_ECB AES_256_ECB

---@class CryptoCipherAlgorithm
---@field private __cryptoCipherAlgorithmBrand true

---@class AES_128_CBC: CryptoCipherAlgorithm
---@class AES_128_ECB: CryptoCipherAlgorithm
---@class AES_256_CBC: CryptoCipherAlgorithm
---@class AES_256_ECB: CryptoCipherAlgorithm

---@alias CryptoDigestAlgorithm 'md' | 'sha1' | 'sha256' | 'sha512'
---@alias CryptoHmacAlgorithm 'md' | 'sha1' | 'sha256' | 'sha512'

---@class _CryptoHashTable
---@field MD5 _CryptoHash_md5
---@field SHA1 _CryptoHash_sha1
---@field SHA256 _CryptoHash_sha256
---@field SHA512 _CryptoHash_512

---@class CryptoHashAlgorithm
---@field private __cryptoHashAlgorithmBrand true

---@class _CryptoHash_md5: CryptoHashAlgorithm
---@class _CryptoHash_sha1: CryptoHashAlgorithm
---@class _CryptoHash_sha256: CryptoHashAlgorithm
---@class _CryptoHash_512: CryptoHashAlgorithm

--------------------------------------------------
--- ## Dante API: Browser
---Creates a browser object that discovers Dante devices on the network. This is useful for knowing whether a device exists on the network.
---@class DanteBrowser
---@field New fun(): DanteBrowserInstance
DanteBrowser = {}

---@class DanteBrowserInstance
---@field Browse fun(device_name: string, event: 'ADDED' | 'REMOVED')  This function is called when a device is added or removed from the network.

--- ## Dante API: Device
---Creates an object that gives access to a specific device on the network. It allows the script to set the GPIO state of the device (for example, turn on LEDs) as well as receive GPIO events (for example, when a button is pressed on the device).
---@class DanteDevice
---@field New fun(): DanteDeviceInstance
DanteDevice = {}

---@class DanteDeviceInstance
---@field SetGpio fun(self: DanteDeviceInstance, value: integer, mask: integer): integer Sets the GPIO state on the device. Value and mask are integers. Returns a numeric ID for the call.
---@field GetGpio fun(self: DanteDeviceInstance): integer Requests the current state of the GPIO. Returns a numeric ID for the call.
---@field Gpio fun(opts: GpioCallbackArgs) Function callback for when GPIO status changes on the device.
---Function callback to determine if the set call succeeded. It takes two arguments: SetID and errorString. The latter will be nil if the call is successful.
---@field Response fun(setID: integer, error: string?)
---Function callback to subscribe to the KeepAlive channel. Allows events when the device connection is lost and is established.
---@field EventHandler fun(device_name: string, event: 'CONNECTION' | 'NO_CONNECTION')

---@class GpioCallbackArgs
---@field TriggerMask integer bit mask of what changed
---@field InputMask integer bit mask of pins set as input
---@field InputValue integer value of pins set as input
---@field OutputMask integer bit mask of pins set as output
---@field OutputValue integer value of pins set as output

--------------------------------------------------
--- ## Design
--- Use the Design functions to return design status and inventory information.
---@class Design
---@field GetStatus fun(): Design_GetStatusResult Return a status table containing design information.
---@field GetInventory fun(): Design_GetInventoryResult Return a table of design inventory information, and the details for each inventory item.
Design = {}

---@class Design_GetStatusResult
---@field private __design_GetStatusResultBrand true
---@field DesignName string
---@field Platform 'Emulator' | string
---@field IsRedundant boolean
---@field DesignCode string

---@class Design_GetInventoryResult
---@field private __design_GetInventoryResult true
---@field Type string
---@field Name string
---@field Location string
---@field Model string
---@field Status { Message: string, Code: integer }

--------------------------------------------------
--- ## dir (Directory)
---Use the directory commands to list folders and files, create folders, and delete folders within the `media/` or `design/` locations on the file system. For security and stability reasons, these are the only locations accessible by the Lua libraries.
---
---The `media/` folder is the location for all media files, while the `design/` folder is the location where uncompressed design configuration files reside while a design is being emulated or running on a Q-SYS Core processor. (It is not intended for storage of user-created design files, and is not remotely accessible.)
---@class dir
---List directories and files at specified path. `path` must begin with `media/` or `design/`.
---@field get fun(path: string): { name: string, type: 'file' | 'directory', size: integer }[]?
---Create a directory at the specified path. `path` must begin with `media/` or `design/`.
---@field create fun(path: string)
---
---Remove an empty directory at the specified path.
---- `path` must begin with `media/` or `design/`
---- target must be a directory
---- directory must be empty
---@field remove fun(path: string)
dir = {}

--------------------------------------------------
--- ## Email
---Similar to the E-mailer component, the Email library allows creation of emails directly from a Lua script.
---@class Email
---@field Send fun(opts: EmailSendOpts)
Email = {}

---@class EmailSendOpts
---@field From string
---@field Subject string
---@field Body string
---@field To string[]
---@field CC string[]
---@field Server string
---note: If a username is not specified, it will be taken from the 'From' field.
---@field Username string?
---@field Password string
---@field EventHandler fun(opts: EmailSendOpts, error: string?) Function to call with status.

--------------------------------------------------
--- ## EzSVG
--- **Types not implemented**. [EzSVG](https://github.com/cappelnord/EzSVG/) is an external library with no Q-SYS specific documentation. It has also not been maintained since January 2024.
---@deprecated
local EzSVG

--------------------------------------------------
--- ## JSON
--- Use the JSON module to encode and decode Lua tables to and from JSON strings.
--- > Note: For faster performance, and to avoid raising execution count errors with large amounts of data, use RapidJSON instead.
---
--- To use the JSON module, add the following line to your script: `require("json")`
---@class json
---Returns the Lua object JSON encoded into a string.
---@field encode fun(lua_object: any): string
---Decodes the JSON encoded data structure, and returns a Lua object with the appropriate data.
---@field decode fun(json_string: string): unknown
---Returns a unique value that will be encoded as a null in a JSON encoding.
---See [use case](https://help.qsys.com/Index.htm#Control_Scripting/Using_Lua_in_Q-Sys/JSON.htm?TocPath=Q-SYS%2520Designer%2520Software%257CControl%2520Scripting%257CQ-SYS%2520Extensions%2520to%2520Lua%257C_____11)
---@field null fun(): jsonNull
json = {}

---@class jsonNull
---@field private _jsonNullBrand true

--------------------------------------------------
--- ## Log
--- Use the Log object to write messages and errors to the Q-SYS Core processor's system log file.
---@class Log
---Write a log message to the Core's log file.
---@field Message fun(msg: string)
---Write an error message to the Core's log file.
---@field Error fun(err: string)
Log = {}

--------------------------------------------------
--- ## Lua bitstring
--- Bitstring is useful for network protocol programming and for manipulation of bit based file formats. It provides conversion of strings to binary and hexadecimal formats.
---
--- To use the bitstring module, add the following line to your script: `require("bitsring")`
---
--- ### Substring Parameters
--- Substring parameters allow you to handle different parts of the same string parameter in consecutive invocations, thus making most parsing tasks more efficient.
--- Substring parameters specify substring that starts at start and ends at end inclusively. Parameters may be negative. 1, -1 specify the whole string.
--- Substring parameters behave similarly to `string.Fsub` parameters; however, it is illegal for start or end to be out of bounds.
---
--- ### Format Specification
--- The format string passed to pack / unpack function consists of elements separated by a coma and optional white space. Each element specifies a value that is packed or unpacked, its size, type, and endianess.
--- These element parts are delimited by ':'. Examples of this would include:
---
--- ```
--- format            ::= element | element-list
--- element           ::= size ':' type ':' [endianess]
--- size              ::= number | all | rest
--- type              ::= int | bin | float
--- endianess         ::= big | little
--- element-list      ::= element element-delimiter element-list [ element-delimiter ]
--- element-delimiter ::= [' ' | '\t' | '\n' ] ',' [' ' | '\t' | '\n' ]
--- ```
---
---@class bitstring
---Pack one or more elements as specified by format or by bitmatch into regular Lua string.
---
---Returns a regular Lua string, or nil in case of error.
---@field pack fun(format: string, ...: any): string?
---Unpack one or more elements as specified by format or by bitmatch and return them as multiple values. Substring of `s` may be specified by start and end parameters.
---
---`format` is a String representing how the data is to be unpacked. The string contains one or more elements.
---Each element is made of two parts and a number representing the number of bits then a variable type.
---Value options are int, bin or float. You can also optionally specify the endianness of the data with big or little. For example 3:int will take three bits as an integer,
---8:int:little would be 8 bits converted to an integer with little endianness.
---@field unpack fun(format: string, bitstring: string): ...
---Compiles format into bitmatch object. Returns nil in case of error.
---@field compile fun(format: string): BitMatch?
---Dump string into multi line “offset – binary digits - text” similar to xxd -b output. Useful for visually validating UTF-8 input.
---> Note: Lines are separated by `\n`.
---Returns `nil` in case of error.
---@field bindump fun(s: string, start: integer?, end: integer?): string?
---Dumps string into multi line, similar to xxd output.
---Returns `nil` in case of error.
---@field hexdump fun(s: string, start: integer?, end: integer?): string?
---Dumps string into single line binary digit stream.
---Returns `nil` in case of error.
---@field binstream fun(s: string, start: integer?, end: integer?): string?
---Dumps string into single line hexadecimal digit stream.
---Returns `nil` in case of error.
---@field hexstream fun(s: string, start: integer?, end: integer?): string?
---Convert binary stream of bytes to regular Lua string.
---Returns `nil` in case of error.
---@field frombinstream fun(s: string, start: integer?, end: integer?): string?
---Convert hexadecimal stream of bytes to regular Lua string.
---Returns `nil` in case of error.
---@field fromhexstream fun(s: string, start: integer?, end: integer?): string?
bitstring = {}

---@alias BitMatch unknown

--------------------------------------------------
--- ## LuaDate
--- > Note: `LuaDate` is external to Q-SYS, and not fully documented on the Q-SYS site. See the [module's own documentation](https://tieske.github.io/date/) for more.
---
--- LuaDate is a Lua module for date and time calculation and retrieval using the Gregorian Date system. LuaDate allows you to take advantage of the following features:
--- - Date and Time string parsing
--- - Time addition and substraction
--- - Time span calculation
--- - Local time support
--- - Formats Date and Time like `strftime`
---
--- ### Usage
--- To use LuaDate, add the following line to your script:
--- ```lua
--- ---@type LuaDate <- include this for type annotations
--- local date = require "date"
--- ```
---
--- ### Metamethod
--- In addition to the discoverable methods, the object returned from `require "date"` is also **callable** with a number of different parameters:
--- ```lua
--- local date = require "date"
--- a = date(2006, 8, 13)                           assert(a == date("Sun Aug 13 2006"))
--- b = date("Jun 13 1999")                         assert(b == date(1999, 6, 13))
--- c = date(1234483200)                            assert(c == date("Feb 13 2009"))
--- d = date({year=2009, month=11, day=13, min=6})  assert(d == date("Nov 13 2009 00:06:00"))
--- e = date()                                      assert(e)
--- ```
--- Read about these arguments in [LuaDate's documentation](https://tieske.github.io/date/).
---
--- ### Limitations
--- - This module does not recognize leap seconds.
--- - It assumes that a day as exactly 24*60*60 seconds.
--- - The Lua number must be a double C data type.
--- - This module supports dates that are greater than `Mon Jan 01 1000000 BCE 00:00:00` and less than `Mon Jan 01 1000001 00:00:00`.
---
--- ### Local Time Support
--- This module supports local time. Local Time is: `Local=UTC + bias`
---
--- The bias is time zone offset plus the daylight savings if in effect. The bias is retrieved using the Lua function `os.date` and `os.time`.
---
--- It assumes that the Lua function `os.time` returns the number of seconds since the start time (called "epoch").
---
--- If the time value is outside the allowable range of times, usually `Jan 01 1970 00:00:00` to `Jan 19 2038 03:14:07`, the bias will be retrieved using the equivalent year inside the allowable range.
--- > Note: Two years are considered equivalent if they have the same leap year and starting weekday.
---
--- The function that needs local time support are `date(true)` to get the current UTC time; `date(false)` to get the current local time; `date(num_time)`, `dateObj:getbias()`, `dateObject:fmt(str)` when str has a `%Z` or `%z`.
---
--- ### Parsable Date Value
--- Parsable date value is a lua value that can be converted to a `dateObject`. This value must be `num_time`, or `tbl_date`, or `str_date` or `bool_now` argument described in the date `LuaDate` method.
---
--- ### Parsable Month Value
--- If a function needs a month value it must be a string or a number. If the value is a string, it must be the name of the month full or abbreviated. If the value is a number, that number must be 1-12 (January-December).
---
--- An abbreviated month is the first three letters of the month's full name. "May" remains `May`, "September" becomes `Sep`, etc.
---
--- If the value does not represent a month, that is equivalent to passing a nil value.
---@class LuaDate: __p_LuaDateProto
---Subtract the date and time value of two `dateObject` and returns the resulting `dateObject`. Returns nil on failure.
---@field diff fun(var_date1: LuaDateObject, var_date2: LuaDateObject): LuaDateObject?
---Returns dateObject whose date and time value is the Operating System epoch.
---@field epoch fun(var_date1: LuaDateObject, var_date2: LuaDateObject): LuaDateObject?
---@field isleapyear fun(var_year: number | LuaDateObject): boolean
---@overload fun(self: LuaDate): LuaDateObject
---@overload fun(self: LuaDate, num_time: number): LuaDateObject
---@overload fun(self: LuaDate, tbl_date: LuaDateTableDate): LuaDateObject
---@overload fun(self: LuaDate, str_date: string): LuaDateObject
---@overload fun(self: LuaDate, bool_now: boolean): LuaDateObject
---@overload fun(self: LuaDate, int_year: integer, var_month: integer, int_day: integer, num_hour: number?, num_min: number?, num_sec: number?, int_ticks: integer?): LuaDateObject?

---@class __p_LuaDateProto
---@field private __p_LuaDateProtoBrand true

---Either a LuaDate `dateObject` ([described here](https://tieske.github.io/date/#dateObject)), or a [parsable date value](https://tieske.github.io/date/#ParsableDateValue).
---@alias LuaDateObject DateObject | ParsableDateValue

---See the [LuaDate documentation](https://tieske.github.io/date/) for a full list of methods.
---@class DateObject
---@field private _dateObjectBrand true

---@class ParsableDateValue
---@field private _parsableDateValueBrand true

--- Required table value. Time (hour, min, sec, or msec) must be supplied if date (year, month, and day) is not given, vice versa.
---@alias LuaDateTableDate LuaDateTableYear | LuaDateTableTime

---@class LuaDateTableTime
---@field year? integer
---@field month? integer
---@field day? integer
---@field hour integer
---@field min integer
---@field sec integer

---@class LuaDateTableYear
---@field year integer
---@field month integer
---@field day integer
---@field hour? integer
---@field min? integer
---@field sec? integer

--------------------------------------------------
--- ## Timer
---@class Timer
---@field New fun(): Timer
---@field EventHandler fun()
---@field Start fun(self: Timer, duration: number) Duration in seconds
---@field Stop fun(self: Timer)
---@field CallAfter fun(callback: function, delay: number)
Timer = {}

--------------------------------------------------
--- ## HttpClient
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
