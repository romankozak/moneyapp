import SwiftUI

public struct LaunchView: View {
    public init() {}

    public var body: some View {
        Text("Hello, World!")
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(red: 0.53, green: 0.81, blue: 0.92))
    }
}

struct LaunchView_Previews: PreviewProvider {
    static var previews: some View {
        LaunchView()
    }
}
