import SwiftUI
import UIKit

enum AppSection: Int, Identifiable, CaseIterable {
    case home, files, sources, installed, search
    var id:Int { rawValue }
    var title:String { ["Trang chủ","Dữ liệu","Nguồn","Đã lưu","Tệp"][rawValue] }
    var systemImage: String {
        switch self {
        case .home: return "house.fill"
        case .sources: return "shippingbox.fill"
        case .installed: return "tray.full.fill"
        case .files: return "square.stack.3d.up.fill"
        case .search: return "folder.fill"
        }
    }
}

@MainActor
struct MidnightNavigation: View {
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @EnvironmentObject private var session:FormaSession
    @EnvironmentObject private var store:StorageManager
    @Binding var selection:AppSection
    let infinity:(Destination)->Void
    let sources:()->Void
    let importItem:(ImportAction)->Void
    let browse:(Bool)->Void
    let accept:(Data,String)->Void
    private var primarySections: [AppSection] { AppSection.allCases }
    private var tabSelection:Binding<Int> {
        Binding(get:{selection.rawValue},set:{selection = AppSection(rawValue:$0) ?? .home})
    }
    private func primaryTitle(for section:AppSection)->String { section.title }
    var body:some View {
        Group {
            if horizontalSizeClass == .regular { regularLayout } else { compactLayout }
        }.onChange(of:selection) { _ in store.refreshFiles() }
    }
    private var compactLayout: some View {
        TabView(selection: tabSelection) {
            ForEach(primarySections) { section in
                sectionContent(section)
                    .tabItem {
                        CompactTabLabel(
                            title: primaryTitle(for: section),
                            systemImage: section.systemImage
                        )
                    }
                    .tag(section.rawValue)
            }
        }
        .toolbarBackground(AppTheme.elevatedSurface, for: .tabBar)
        .toolbarBackground(.visible, for: .tabBar)
    }

    private var regularLayout: some View {
        NavigationSplitView {
            List {
                ForEach(primarySections) { section in
                    Button {
                        withAnimation(.easeInOut(duration: 0.18)) {
                            selection = section
                        }
                    } label: {
                        Label(primaryTitle(for: section), systemImage: section.systemImage)
                            .fontWeight(section.rawValue == selection.rawValue ? .semibold : .regular)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .listRowBackground(
                        section.rawValue == selection.rawValue
                            ? AppTheme.accent.opacity(0.14)
                            : Color.clear
                    )
                    .accessibilityAddTraits(
                        section.rawValue == selection.rawValue ? .isSelected : []
                    )
                }
            }
            .navigationTitle("3105")
            .navigationSplitViewColumnWidth(min: 210, ideal: 240, max: 300)
        } detail: {
            sectionContent(selection)
                .id(selection.rawValue)
        }
        .navigationSplitViewStyle(.balanced)
    }


    @ViewBuilder private func sectionContent(_ section:AppSection) -> some View {
        switch section {
        case .home:
            RepositoryHomeView(infinity:infinity,onSelectSection:{ selection = $0 })
        case .files:
            AppDataBrowserView(openInfinity:infinity,openFolder:{browse(true)})
        case .sources:
            NavigationStack {
                ScrollView {
                    VStack(alignment:.leading,spacing:15) {
                        Text(session.state?.filename ?? "Chưa nạp tệp").font(.headline).textSelection(.enabled)
                        Text("\(session.source?.count ?? 0) byte · \(session.state?.dirty ?? 0) thay đổi").hint()
                        DetailLink(symbol:"square.and.arrow.down",title:"Nạp tệp",detail:"Chọn assetindexer hoặc GLB từ Tệp",action:sources).surface()
                        DetailLink(symbol:"cube",title:"Mẫu tích hợp",detail:"Nạp lại mẫu đi kèm ứng dụng") { importItem(.sample) }.surface()
                        DetailLink(symbol:"pin",title:"Nguồn đã ghim",detail:"Đọc bản đã ghim hoặc mẫu mặc định") { importItem(.original) }.surface()
                        DetailLink(symbol:"arrow.left.arrow.right",title:"So sánh bản xuất",detail:"Kiểm tra các byte khác nhau") { importItem(.compare) }.surface().disabled(session.source == nil)
                        Button("Mở Fload Infinity") { infinity(.home) }.buttonStyle(AccentButton())
                    }.padding(17)
                }.background(AppTheme.pageBackground).navigationTitle("Nguồn")
            }
        case .installed:
            NavigationStack {
                List {
                    Section("Bản xuất trong app") { saved(store.savedFiles) }
                    Section("Bản sao lưu") { saved(store.backupFiles) }
                    Section {
                        Button("Quản lý bản sao",action:sources)
                        Button("Khôi phục Avatar") { selection = .files }
                    }
                }.navigationTitle("Đã lưu").onAppear { store.refreshFiles() }
            }
        case .search:
            InfintyBrowser(embedded:true,load:accept)
        }
    }
    @ViewBuilder private func saved(_ list:[StoredFileItem]) -> some View {
        if list.isEmpty { Text("Chưa có tệp").foregroundColor(.secondary) }
        ForEach(list) { item in
            Button { importItem(.stored(item)) } label: {
                VStack(alignment:.leading,spacing:5) {
                    Text(item.name).lineLimit(2).foregroundColor(.primary)
                    Text("\(item.size) byte · " + item.modifiedDate.formatted(date:.numeric,time:.shortened)).hint()
                }
            }
        }
    }
}

private struct CompactTabLabel: View {
    let title: String
    let systemImage: String

    @ViewBuilder
    var body: some View {
        if let image = UIImage(
            systemName: systemImage,
            withConfiguration: UIImage.SymbolConfiguration(pointSize: 17, weight: .medium)
        )?.withRenderingMode(.alwaysTemplate) {
            Image(uiImage: image)
        } else {
            Image(systemName: systemImage)
                .font(.system(size: 17, weight: .medium))
        }
        Text(title)
    }
}

