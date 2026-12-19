import QtQuick
import QtMultimedia

import QGroundControl

VideoOutput {
    objectName: "videoContent"

    // Do NOT use `orientation` to correct for stream orientation tags — VideoOutput composes
    // orientation on top of the QVideoFrame's own rotation()/mirrored() metadata that
    // GstAppSinkAdapter forwards from GstVideoOrientationMeta, so that would double-rotate.
    // Users of this component may set it only as an additional user-selected display offset
    // (see videoSettings.videoRotation in FlightDisplayViewVideo.qml).

    // videoFit enum: 0=Fit Width, 1=Fit Height, 2=Fill, 3=No Crop. The container
    // handles fit-width/fit-height sizing; only Fill needs the cropping fillMode.
    fillMode: QGroundControl.settingsManager.videoSettings.videoFit.rawValue === 2
              ? VideoOutput.PreserveAspectCrop
              : VideoOutput.PreserveAspectFit

    Connections {
        target: QGroundControl.videoManager
        function onImageFileChanged(filename) {
            grabToImage(function(result) {
                if (!result.saveToFile(filename)) {
                    console.error('Error capturing video frame');
                }
            });
        }
    }
}
