import SwiftUI

struct ContentView: View {
    @State private var items: [Date] = []
    @State var Monaco: Bool = false
    var body: some View {
        VStack {
            HStack {
                Spacer()
                Menu("Settings", systemImage: "gearshape.fill") {
                    Toggle("Monaco Editor Mode (Not even bundled yet.)", isOn: $Monaco)
                    Text(
                        "Only use Monaco if you are using non-swift files, as Runestone can't hilight React, C or Java"
                    )

                }
            }
            TabView {
                Tab("Editor", systemImage: "chevron.left.forwardslash.chevron.right") {
                    CodePage()
                }
                Tab("Preview", systemImage: "iphone") {
                    //Placeholder
                }
            }
        }
    }
}
