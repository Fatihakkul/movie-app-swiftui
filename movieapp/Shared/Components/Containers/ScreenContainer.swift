import SwiftUI

struct ScreenContainer<Content: View>: View {
    let content: (GeometryProxy) -> Content

    init(@ViewBuilder content: @escaping (GeometryProxy) -> Content) {
        self.content = content
    }

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                LinearGradient(
                    colors: [
                        AppColors.background.linearBackgroundStart,
                        AppColors.background.linearBackgroundEnd
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                content(geometry)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .padding(.horizontal, Layout.Responsive.horizontalPadding(geometry))
            }
        }
    }
}
