# 香港天气助手（Hong Kong Weather Assistant）

一个面向 Windows 10/11 x64 的轻量桌面天气与穿衣建议应用。

## 功能
- 获取香港天文台开放数据：实时天气、九天天气预报、天气警告。
- 根据温度、湿度、风力和降雨概率生成规则型穿衣建议。
- 分析未来数日升降温、降雨和天气变化。
- 每天 09:00 自动刷新软件首页数据（不弹出 Windows 通知）。
- 手动刷新、显示数据更新时间、网络错误提示。
- 本地缓存最近一次成功获取的数据；离线时可查看缓存。

## 运行环境
- Windows 10/11 x64
- Python 3.10 或更高版本（仅开发运行需要）
- 网络连接（获取实时天气需要）

## 开发运行
```powershell
py -3.11 -m venv .venv
.\\.venv\\Scripts\\Activate.ps1
pip install -r requirements.txt
python main.py
```

## 构建 Windows EXE
在 Windows 电脑上双击 `build_windows.bat`，或在 PowerShell 中运行：
```powershell
.\build_windows.bat
```
构建完成后，单文件程序位于 `dist\HongKongWeatherAssistant.exe`。

## 制作安装包
安装 [Inno Setup 6](https://jrsoftware.org/isinfo.php)，打开 `installer.iss` 并编译。
安装包输出到 `release\HongKongWeatherAssistant_Setup.exe`。
也可以先生成 EXE，再按 Inno Setup 的说明编译安装脚本。

## 数据来源
香港天文台开放数据接口：
- 实时天气：`https://data.weather.gov.hk/weatherAPI/opendata/weather.php?dataType=rhrread&lang=tc`
- 九天天气预报：`https://data.weather.gov.hk/weatherAPI/opendata/weather.php?dataType=fnd&lang=tc`
- 天气警告：`https://data.weather.gov.hk/weatherAPI/opendata/weather.php?dataType=warningInfo&lang=tc`

接口字段可能由数据提供方调整；程序对部分缺失字段做了容错处理。天气预报仅供参考，官方警告请以香港天文台最新发布为准。

## 说明
本版本为 V0.1 初始可运行版本。每日 09:00 刷新采用应用运行期间的定时检查：若软件关闭，下一次启动时会立即刷新过期数据。它不会在后台常驻，也不会主动弹出系统通知。
