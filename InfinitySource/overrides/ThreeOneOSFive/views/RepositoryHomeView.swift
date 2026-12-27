import SwiftUI

@MainActor
struct RepositoryHomeView: View {
    @EnvironmentObject private var session:FormaSession
    @EnvironmentObject private var destination:AvatarDestination
    let infinity:(Destination)->Void
    let onSelectSection:(AppSection)->Void
    var body:some View {
        NavigationStack {
            ScrollView {
                LazyVStack(alignment:.leading,spacing:18) {
                    hero
                    DetailLink(symbol:"folder.badge.gearshape",title:"Thư mục Avatar",
                        detail:destination.target?.name ?? "Liên kết thư mục để dán và khôi phục") {
                        onSelectSection(.files)
                    }.surface()
                    if destination.latest != nil {
                        DetailLink(symbol:"doc.on.clipboard",title:"Bản vừa tạo",detail:destination.status.isEmpty ? "Mở Dữ liệu để dán tệp" : destination.status) {
                            onSelectSection(.files)
                        }.surface()
                    }
                    quickActions
                }.frame(maxWidth:720).frame(maxWidth:.infinity).padding(18)
            }
            .background(AppTheme.pageBackground)
            .navigationTitle("3105").navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement:.navigationBarLeading) { AppLogo(size:30) }
                ToolbarItem(placement:.navigationBarTrailing) {
                    Button { infinity(.settings) } label: { Image(systemName:"gearshape") }.accessibilityLabel("Cài đặt")
                }
            }
        }
    }
    private var hero: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack(spacing: 8) {
                Circle()
                    .fill(AppTheme.accent)
                    .frame(width: 7, height: 7)
                Text("3105 / MIDNIGHT")
                    .font(.system(size: 11, weight: .bold, design: .monospaced))
                    .tracking(2.6)
                    .foregroundStyle(AppTheme.accent)
                Spacer()
                Image(systemName: "square.stack.3d.up.fill")
                    .font(.title2.weight(.semibold))
                    .foregroundStyle(AppTheme.accent)
                    .frame(width: 44, height: 44)
                    .background(AppTheme.accent.opacity(0.12),
                                in: RoundedRectangle(cornerRadius: 14))
            }

            Text("Fload Infinity")
                .font(.system(size: 35, weight: .bold, design: .rounded))
                .tracking(-1.2)
                .fixedSize(horizontal: false, vertical: true)
                .foregroundStyle(.white)

            Text("Chỉnh Avatar, AIM và mô hình 3D trong cùng một phiên.")
                .font(.subheadline)
                .foregroundStyle(Color.white.opacity(0.70))
                .fixedSize(horizontal: false, vertical: true)

            HStack(spacing: 10) {
                heroMetric(value: session.source?.count ?? 0,
                           label: "byte",
                           symbol: "shippingbox.fill")
                heroMetric(value: session.state?.dirty ?? 0,
                           label: "thay đổi",
                           symbol: "antenna.radiowaves.left.and.right")
            }
            Button { infinity(.home) } label: {
                HStack {
                    Image(systemName:"infinity")
                    Text("Mở Fload Infinity")
                    Spacer()
                    Image(systemName:"arrow.up.right")
                }.padding(.horizontal,6)
            }.buttonStyle(AccentButton())
        }
        .padding(24)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            LinearGradient(
                colors: [
                    Color(red: 0.11, green: 0.18, blue: 0.30),
                    Color(red: 0.07, green: 0.11, blue: 0.22),
                    Color(red: 0.12, green: 0.09, blue: 0.23)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ),
            in: RoundedRectangle(cornerRadius: 28, style: .continuous)
        )
        .overlay {
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .strokeBorder(
                    LinearGradient(
                        colors: [AppTheme.accent.opacity(0.42),
                                 AppTheme.violet.opacity(0.20)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 1
                )
        }
    }

    private func heroMetric(value: Int, label: String, symbol: String) -> some View {
        HStack(spacing: 7) {
            Image(systemName: symbol)
                .foregroundStyle(AppTheme.accent)
            Text("\(value)")
                .font(.subheadline.weight(.bold))
                .monospacedDigit()
                .foregroundStyle(.white)
            Text(label)
                .font(.caption2)
                .foregroundStyle(Color.white.opacity(0.65))
                .lineLimit(1)
        }
        .padding(.horizontal, 11)
        .padding(.vertical, 9)
        .background(Color.white.opacity(0.075),
                    in: Capsule(style: .continuous))
    }

    private var quickActions: some View {
        VStack(alignment: .leading, spacing: 13) {
            HStack {
                Text("TRUY CẬP NHANH")
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .tracking(2.1)
                Spacer()
                Image(systemName: "arrow.up.right")
                    .foregroundStyle(AppTheme.accent)
            }
            .foregroundStyle(.white)

            LazyVGrid(
                columns: [GridItem(.flexible(), spacing: 12),
                          GridItem(.flexible(), spacing: 12)],
                spacing: 12
            ) {
                shortcut(title:"Avatar",subtitle:"Dán và khôi phục",symbol:"person.crop.square",tint:AppTheme.accent,section:.files)
                shortcut(title:"Nguồn",subtitle:"Nạp và so sánh",symbol:"square.and.arrow.down",tint:AppTheme.violet,section:.sources)
                shortcut(title:"Đã lưu",subtitle:"Tệp và bản sao",symbol:"tray.full",tint:Color(red:0.52,green:0.77,blue:1),section:.installed)
                shortcut(title:"Quản lý tệp",subtitle:"HEX · Plist · ZIP",symbol:"folder",tint:Color.orange,section:.search)
            }
        }
    }

    private func shortcut(
        title: String,
        subtitle: String,
        symbol: String,
        tint: Color,
        section: AppSection
    ) -> some View {
        Button {
            onSelectSection(section)
        } label: {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Image(systemName: symbol)
                        .font(.system(size: 19, weight: .semibold))
                        .foregroundStyle(tint)
                        .frame(width: 44, height: 44)
                        .background(tint.opacity(0.15),
                                    in: RoundedRectangle(cornerRadius: 13))
                    Spacer(minLength: 0)
                    Image(systemName: "arrow.up.right")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.white.opacity(0.35))
                }
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.subheadline.weight(.bold))
                        .foregroundStyle(.white)
                        .lineLimit(1)
                    Text(subtitle)
                        .font(.caption2)
                        .foregroundStyle(Color.white.opacity(0.56))
                        .lineLimit(1)
                }
            }
            .frame(maxWidth: .infinity, minHeight: 110, alignment: .leading)
            .padding(15)
            .background(AppTheme.elevatedSurface,
                        in: RoundedRectangle(cornerRadius: 22, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 22, style: .continuous)
                    .strokeBorder(Color.white.opacity(0.09), lineWidth: 1)
            }
            .contentShape(RoundedRectangle(cornerRadius: 22))
        }
        .buttonStyle(RepositoryCardButtonStyle())
        .accessibilityLabel(title)
        .accessibilityHint(subtitle)
    }

}
private struct RepositoryCardButtonStyle: ButtonStyle {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .opacity(configuration.isPressed ? 0.72 : 1)
            .animation(
                reduceMotion ? nil : .easeOut(duration: 0.12),
                value: configuration.isPressed
            )
    }
}

