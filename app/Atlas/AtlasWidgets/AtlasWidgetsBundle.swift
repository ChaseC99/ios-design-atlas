import SwiftUI
import WidgetKit

@main
struct AtlasWidgetsBundle: WidgetBundle {
    var body: some Widget {
        AtlasReadingWidget()
        AtlasWaterWidget()
        AtlasDestinationWidget()
        AtlasJourneyLiveActivity()
        AtlasLampControl()
    }
}
