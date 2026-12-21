import QtQuick
import org.kde.plasma.plasma5support as P5Support

// True while Spectacle records the screen (it then has a video stream node in PipeWire).
// Loaded through a Loader and only when wanted, so nothing is polled otherwise; a missing pw-cli just means "not recording".
Item {
    id: root

    property bool recording: false

    P5Support.DataSource {
        engine: "executable"
        interval: 2000
        connectedSources: ["pw-cli ls Node 2>/dev/null | grep -c 'node.name = \"spectacle\"'"]
        onNewData: function (source, d) { root.recording = parseInt(String(d["stdout"] || "0").trim()) > 0; }
    }
}
