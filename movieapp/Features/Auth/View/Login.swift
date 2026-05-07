

import SwiftUI

struct Login: View {
    var body: some View {
        ScreenContainer { geometry in
            VStack {
                Spacer()
                Text("Welcome To Movie App")
                    .font(.largeTitle)
                    .fontWeight(.semibold)
                    .foregroundStyle(Color(AppColors.Text.primaryText))
                    .frame(maxWidth: .infinity)
                
                Spacer()
                BaseButton(onAction: {}, title: "Login").padding(.top)
                Spacer()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
        
}

#Preview {
    Login()
}
