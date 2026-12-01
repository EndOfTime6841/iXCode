import SwiftUI

struct CodePage: View {

    @State var maincd: String = """
            import SwiftUI;@main;struct MyApp: App {var body: some Scene {ContentView();};};
        """
    @State var HiddenFiles: Bool = false
    var body: some View {
        VStack {
            GroupBox {
                HStack {
                    Menu("Files") {
                        Button("Add File", systemImage: "document.fill") {
                            print("Placeholder")
                        }
                        Button("Add Folder", systemImage: "folder.fill") {
                            print("Made with vibes")
                        }
                        Text("More to come")

                    }
                    Spacer()
                    Menu("Edit") {
                        Button("Undo", systemImage: "arrow.uturn.backward") {
                            print("Placeholder")
                        }
                        Button("Redo", systemImage: "arrow.uturn.forward") {
                            print("Made with vibes")
                        }
                    }
                }
            }
            HStack {
                VStack {
                    ScrollView {
                        
                    }
                }
                    .padding()
                    .border(Color.pink, width: 20)
                VStack {
                    ScrollView {
                        RSView()
                    }
                }
                    .padding()
                    .border(Color.blue, width: 2)
            }
        }
    }
}
