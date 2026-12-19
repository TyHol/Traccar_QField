import QtQuick
// Only the capability flags the plugin checks (QField's PlatformUtilities::Capability)
QtObject {
    enum Capability { NoCapabilities = 0, CustomExport = 16, CustomSend = 32 }
}