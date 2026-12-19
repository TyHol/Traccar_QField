pragma Singleton
import QtQuick
// Files the plugin writes: path → content (nothing touches the disk)
QtObject {
    property var written: ({})
    property var refuse: []         // path prefixes whose writes fail (a folder that can't be made)
    function writeFileContent(path, content) {
        for (var i = 0; i < refuse.length; i++) if (String(path).indexOf(refuse[i]) === 0) return false
        written[path] = String(content)
        return true
    }
}