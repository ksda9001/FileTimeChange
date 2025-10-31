# 提示用户输入目标时间
Write-Host "请输入目标时间（格式如：2025-09-15 14:30:00）："
$InputTime = Read-Host
$TargetTime = Get-Date $InputTime

# 日志文件路径（和脚本同目录）
$LogFile = Join-Path (Split-Path $MyInvocation.MyCommand.Path) "SetFileTime.log"

# 写入日志头
Add-Content -Path $LogFile -Value ("`n==== 执行时间: {0} ====" -f (Get-Date))
Add-Content -Path $LogFile -Value ("目标时间: {0}" -f $TargetTime)

foreach ($FilePath in $args) {
    if (Test-Path $FilePath) {
        $Item = Get-Item $FilePath
        try {
            # 修改当前项（无论是文件还是文件夹）本身的时间
            $Item.CreationTime   = $TargetTime
            $Item.LastWriteTime  = $TargetTime
            $Item.LastAccessTime = $TargetTime
            Write-Host "已修改目标项时间：" $Item.FullName
            Add-Content -Path $LogFile -Value ("已修改目标项: {0}" -f $Item.FullName)
        } catch {
            Write-Host "跳过无法修改的目标项：" $Item.FullName
            Add-Content -Path $LogFile -Value ("跳过目标项: {0}" -f $Item.FullName)
        }
        if ($Item.PSIsContainer) {
            # 文件夹递归处理（PowerShell 2.0 没有 -File 参数）
            $Files = Get-ChildItem -Path $FilePath -Recurse -ErrorAction SilentlyContinue | Where-Object { -not $_.PSIsContainer }
            foreach ($File in $Files) {
                try {
                    $File.CreationTime  = $TargetTime
                    $File.LastWriteTime = $TargetTime
                    $File.LastAccessTime = $TargetTime
                    Write-Host "已修改：" $File.FullName
                    Add-Content -Path $LogFile -Value ("已修改: {0}" -f $File.FullName)
                } catch {
                    Write-Host "跳过无法修改的文件：" $File.FullName
                    Add-Content -Path $LogFile -Value ("跳过: {0}" -f $File.FullName)
                }
            }
        } else {
            # 单个文件
            $Item.CreationTime  = $TargetTime
            $Item.LastWriteTime = $TargetTime
            $Item.LastAccessTime = $TargetTime
            Write-Host "已修改：" $Item.FullName
            Add-Content -Path $LogFile -Value ("已修改: {0}" -f $Item.FullName)
        }
    } else {
        Write-Host "路径无效：" $FilePath
        Add-Content -Path $LogFile -Value ("无效路径: {0}" -f $FilePath)
    }
}

Write-Host "所有文件时间已更新为：" $TargetTime
Add-Content -Path $LogFile -Value "==== 执行结束 ===="
