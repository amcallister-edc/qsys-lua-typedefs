# Q-Sys Lua Type Definitions

A [Lua annotations file](https://luals.github.io/wiki/definition-files) that provides type definitions for Q-SYS Lua extensions.

## Requirements
- The Lua language server (included in the VSCode Lua extension)
- An IDE or code editor with language server support
- A separate `.luarc.json` for each script
> [!IMPORTANT]
> This does not work for the integrated Q-Sys Designer script editor.

## Installation and Updating

### As a Git submodule (recommended)
1. In your workspace root, run `git submodule add https://github.com/amcallister-edc/qsys-lua-typedefs <path>`
2. In each `.luarc.json`, point `workspace.library` at `<path>`
3. The Lua language server will now provide type checking, type hints, and autocomplete for Q-SYS Lua modules.
4. To update, run `git submodule update --init --recursive`

### From scratch
1. Download `qsys.d.lua` to your repository (recommended: `<project-root>/types/qsys`)
2. In your workspace with your lua scripts, create a `.luarc.json` file with the following:
```json
{
    "workspace": {
        "library": ["<project-root>/types/qsys"] // replace with the path you chose in step 1
    }
}
```
3. The Lua language server will now provide type checking, type hints, and autocomplete for Q-SYS Lua modules.
4. To update, you must manually download the file again, placing it in the same directory as before.

## Recommended Project Structure

```
. (project root)
├── qsys/ 
│   ├── project.qsys
│   └── project_v2.qsys
├── scripts/
│   ├── camera.lua
│   ├── camera.d.lua
│   ├── announcer.lua
│   └── announcer.d.lua
├── CHANGELOG.md
└── .luarc.json
```
- `qsys` - Q-SYS designer files
- `scripts` - Lua scripts, edited and type-checked here before being deployed to the design
    - `script.lua` - The script in question, 
    - `script.d.lua` - To get the most out of the type system, write a corresponding definition file for each script. See [Examples](#examples) for more.
- `CHANGELOG.md` - Best practice to document what changes you've made.

## Interfaces

### ControlIO

### HTTPClient

### TCPSocket

### Timer

### UDPSocket

## Examples

```lua
-- script.d.lua

---@meta

---@class Controls: ControlIO
---@field Command Control_Text_Combobox
---@field Contact Control_Array<Control_ButtonToggle>
---@field IPAddress Control_Textbox
---@field Port Control_Textbox
---@field Send Control_ButtonTrigger
---@field Status Control_Textbox
---@field Variable Control_Textbox
---@field Vol Control_Knob values 0 - 20 @ 5% per step
Controls = {}
```
