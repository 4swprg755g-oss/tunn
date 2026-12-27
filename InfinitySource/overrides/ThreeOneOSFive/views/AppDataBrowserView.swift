import SwiftUI

@MainActor
struct AppDataBrowserView: View {
    @EnvironmentObject private var session:FormaSession
    @EnvironmentObject private var destination:AvatarDestination
    let openInfinity:(Destination)->Void
    let openFolder:()->Void

    var body:some View {
        NavigationStack {
            ScrollView {
                VStack(alignment:.leading,spacing:16) {
                    VStack(alignment:.leading,spacing:11) {
                        SectionLabel(name:"Fload Infinity",trailing:"AVATAR")
                        Text(session.state?.filename ?? "Chưa có nguồn").font(.subheadline.monospaced()).textSelection(.enabled)
                        HStack {
                            Button("Avatar") { openInfinity(.avatar) }.buttonStyle(AccentButton())
                            Button("AIM") { openInfinity(.aim) }.buttonStyle(AccentButton(filled:false))
                            Button("Cơ thể") { openInfinity(.bodyTab) }.buttonStyle(AccentButton(filled:false))
                        }
                    }.surface()
                    if let latest = destination.latest {
                        VStack(alignment:.leading,spacing:11) {
                            SectionLabel(name:"Bản vừa tạo",trailing:"\(latest.bytes.count) B")
                            Text(latest.name).font(.footnote.monospaced()).textSelection(.enabled)
                            if let target = destination.target {
                                AvatarPasteButton(item:target,output:latest)
                            } else {
                                Text("Chọn thư mục và tên tệp đích bên dưới để dán bản này.").hint()
                            }
                        }.surface()
                    }
                    if destination.target != nil {
                        DetailLink(symbol:"folder.fill",title:"Mở thẳng thư mục avatar",detail:destination.target?.name ?? "",action:openFolder).surface()
                    }
                    DestinationCard()
                }.frame(maxWidth:720).frame(maxWidth:.infinity).padding(16)
            }.background(AppTheme.pageBackground)
            .navigationTitle("Dữ liệu").navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement:.navigationBarTrailing) {
                    Button { openInfinity(.home) } label: { Image(systemName:"infinity") }.accessibilityLabel("Fload Infinity")
                }
            }
        }
    }
}
