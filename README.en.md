# VeloRoute Manager

VeloRoute Manager is a local-first Windows desktop app for organizing and analyzing cycling routes. Keep planned GPX routes and FIT recordings in one library, compare them on a map, and inspect distance, climbing metrics, and elevation profiles.

[Downloads and release history](https://github.com/Chanisyu/VeloRoute-Manager/releases) · [简体中文](README.md)

![The Simplified Chinese route library showing sample cycling statistics and an elevation profile](documentation/route-profile.png)

- Import GPX tracks and routes, plus FIT activity or course files containing usable GPS records. Organize routes in folders and control their visibility on the map.
- Inspect horizontal distance and elevation profiles. GPX climbing metrics are estimates from track elevations. FIT ascent, descent, and grade come from device session summaries when present.
- Overlay routes by route or folder color on Mapbox Outdoors, OpenStreetMap, or AMap. Online maps require connectivity and provider credentials.
- Import, analyze, and save routes locally. Export a JSON library backup or a GPX copy. The desktop app can open a copy in the online GPX Studio editor for manual export and reimport.

Choose the Windows x64 installer listed on the relevant release page. The app UI and detailed guides are in Simplified Chinese. The current source requires Node.js 22.22.3 and npm 10.9.8 for development.

[User guide](documentation/USER-GUIDE.md) · [Data and online services](documentation/DATA-AND-SERVICES.md) · [Statistics](STATISTICS.md) · [Development](DEVELOPMENT.md) · [Changelog](CHANGELOG.md) · [Security](SECURITY.md)

Project source is available under the [MIT License](LICENSE). Map content, attribution, and online services follow their providers’ terms.
