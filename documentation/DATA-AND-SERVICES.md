# 数据与第三方服务

[项目首页](../README.md) · [用户指南](USER-GUIDE.md) · [保存与恢复机制](../STORAGE.md)

## 本地路线库

导入解析、统计、高程剖面、路线管理与 JSON 备份在当前设备执行。应用没有账号、业务后端或路线云同步。保存和导出的路线含精确坐标、高程、名称和简介，可能显示住宅、工作地点或出行习惯。路线库和 JSON 备份以明文保存。使用共享设备、同步盘或公开工单时，应按实际使用场景保护这些文件。

通常可在 Windows 地址栏输入 `%APPDATA%\veloroute-manager` 查看桌面的数据目录。`storage.json` 是应用路线库，`storage.json.bak` 是上一份有效快照，发生恢复后还可能有受保护的损坏原文。备份包含路线库与 Mapbox Public Access Token。恢复 JSON 会替换路线库与其中的设置，高德凭据单独存储。[文件结构、迁移与恢复规则](../STORAGE.md)

## 地图与网络请求

| 服务 | 请求与数据边界 | 凭据 |
| --- | --- | --- |
| Mapbox Outdoors | Mapbox GL JS 3.9.4 随应用安装。样式、瓦片、字体、图标和倾斜时所需 DEM 由在线服务提供。应用按地图视角请求资源，并在客户端叠加路线 GeoJSON。Mapbox SDK 也可产生地图事件请求。 | 仅使用 Public Access Token。应用向 Mapbox 请求样式瓦片以校验 Token。配置随路线存储和 JSON 备份保存。 |
| OpenStreetMap | 直接请求 OSM 公共服务器的可见 PNG 瓦片。当前模式沿用 Mapbox GL JS、Token 校验与倾斜时的 Mapbox DEM。OSM 瓦片请求无需 Mapbox 凭据，桌面请求使用独立的应用标识。 | OSM 无需账户。应用仍要求有效的 Mapbox Public Access Token 进入此底图。 |
| 高德地图 | 隔离子页加载官方高德 JS API 2.0、底图和服务资源。宿主把可见路线的 ID、名称、距离、样式及转换后的轨迹坐标交给隔离页绘制。因此该页执行的 SDK 可以访问显示副本。 | 需要 Web 端 JS API Key 和安全密钥。桌面通过 Electron `safeStorage` 独立加密保存，浏览器预览使用标签页的 `sessionStorage`。启用底图时凭据交给客户端 SDK。 |

各在线服务可能接触 IP 地址及请求元数据。瓦片请求中的瓦片编号与视角有关，缩放到指定路线也会改变请求范围。VeloRoute 的底图集成没有上传 GPX/FIT 原文件或将路线库同步到第三方的接口。第三方 SDK 与站点按其服务条款和隐私政策工作。

- **Mapbox**。申请客户端 Public Token，按账户确认配额、权限和费用。截图和地图展示应保留适用署名。[访问令牌](https://docs.mapbox.com/help/dive-deeper/access-tokens/) · [价格](https://www.mapbox.com/pricing) · [署名](https://docs.mapbox.com/help/dive-deeper/attribution/) · [条款](https://www.mapbox.com/legal/tos)
- **OpenStreetMap**。地图数据与公共瓦片托管是两项资源。应用通过 Mapbox 署名控件显示 OSM 贡献者链接，公共服务有可用量限制，不提供下载离线地图或批量预取的功能。[版权与 ODbL](https://www.openstreetmap.org/copyright) · [瓦片使用政策](https://operations.osmfoundation.org/policies/tiles/)
- **高德地图**。保留 SDK 的底图品牌与署名。应用使用客户端 `securityJsCode` 模式，密钥运行时按该模式可被客户端读取。高德还提供适用于自有服务端的代理模式，凭据申请和使用配额以账户及开放平台政策为准。[JS API 接入](https://lbs.amap.com/api/javascript-api-v2/prerequisites) · [安全密钥](https://lbs.amap.com/api/javascript-api-v2/guide/abc/jscode) · [服务协议](https://lbs.amap.com/pages/terms)

### 坐标和显示副本

GPX 按 WGS 84 经纬度读取，FIT 的半圆坐标换算为十进制度。应用把保存的经纬度视为 WGS 84，GeoJSON 顺序为 `[lon, lat]`。Mapbox 和 OSM 的地图叠加直接使用这些坐标，各段独立成线。切到高德时，宿主使用本地 `coordtransform` 2.1.2 将可绘制分段转成 GCJ-02，地图视角切换时反向近似转换。该库对其判定的中国范围之外保留输入经纬度。转换精度受坐标源与转换规则影响。

持久化文件、路线统计和导出的 GPX 副本继续使用导入的坐标和高程。底图 DEM 用于绘制地形，路线统计与剖面仍读取文件或设备数据。既有路线如果早期导入时已丢失分段，需要原文件才能重新获取分段。[GPX 坐标规范](https://www.topografix.com/GPX/1/1/) · [转换库源码](https://github.com/wandergis/coordtransform) · [统计口径](../STATISTICS.md)

## GPX Studio

- **交接。** 桌面在隔离窗口打开官方 `https://gpx.studio/zh/app`。选择编辑既有路线时，VeloRoute 根据库中点位和高程生成 GPX 1.1 内存副本，含名称和简介。编辑器通过一次性本机地址读取副本，地址失效前最多成功读取一次。桌面编辑窗口使用独立 Chromium 会话，无法使用 VeloRoute 的存储桥接。GPX Studio 使用自己的地图配置。
- **编辑和网络。** 打开副本、裁剪及合并可在编辑器中处理。加载编辑器和在线底图需要网络。自动算路、获取高程等在线功能可能将所选点位或范围交给编辑器的服务提供方。使用编辑器内的其他导入、导出或共享功能时，按该功能的说明处理数据。[文件操作](https://gpx.studio/help/menu/file) · [算路](https://gpx.studio/help/toolbar/routing) · [高程](https://gpx.studio/help/toolbar/elevation)
- **定位。** GPX Studio 用户主动请求定位且得到应用授权后，Windows 提供的位置对当前编辑器页面可见。仅官方顶层编辑页可申请，授权随窗口关闭失效。
- **导回。** 编辑完成后由用户导出 GPX，再导入 VeloRoute。导入结果作为新路线保存。由 FIT 转出的 GPX 副本包含轨迹及已知高程，设备会话统计仍在原 FIT 路线中。
