import SwiftUI

@MainActor
final class ShareCardRenderer {
    func render(payload: ShareCardPayload) -> UIImage? {
        let content = ShareCardView(payload: payload)
            .frame(width: 340, height: 520)

        let renderer = ImageRenderer(content: content)
        renderer.scale = UIScreen.main.scale
        return renderer.uiImage
    }
}
