# FileTimeChange — Windows 文件时间批量修改

[English](README.en.md)

一个 Windows PowerShell 小工具，可为选定文件或文件夹设置创建时间、最后修改时间和最后访问时间。

## 使用方式

1. 将 [RunSetFileTime.bat](RunSetFileTime.bat) 与 [SetFileTime.ps1](SetFileTime.ps1) 放在同一目录。
2. 先在自己拥有或已获授权的测试副本上尝试。将需要处理的文件或文件夹拖到 BAT 文件上。
3. 按提示输入目标日期时间（例如 `2025-09-15 14:30:00`）。
4. 查看终端结果以及脚本目录里生成的 `SetFileTime.log`。

## 行为与注意事项

- 支持单个文件、多个传入路径及文件夹递归修改；隐藏项也可能被处理。
- 脚本会尝试修改三种文件系统时间属性，并记录成功、失败和无效路径。
- 时间的解析取决于 Windows 当前区域设置。修改不是可撤销操作；日志不保存各项原来的时间，不能靠日志恢复。
- 不要用于证据、审计记录、系统文件或不属于你的数据。建议事先备份原始文件及其时间属性。

## 文件说明

| 文件 | 作用 |
| --- | --- |
| [RunSetFileTime.bat](RunSetFileTime.bat) | Windows 拖放启动入口 |
| [SetFileTime.ps1](SetFileTime.ps1) | 时间解析、递归处理与日志记录 |

环境：Windows 及可用的 PowerShell；修改需要目标文件权限。本次为源码文档核对，未实际修改文件。

## 许可证

目前未提供独立许可证文件。
