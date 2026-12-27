# 3105 Midnight · Fload Infinity 9.3

Ứng dụng SwiftUI cho iOS 16 trở lên. Màn hình đầu là 3105 Midnight. Bấm **Mở Fload Infinity** để chỉnh. Nút **3105** đưa bạn trở về với phiên hiện tại. Nút **Dữ liệu** dẫn thẳng đến mục Avatar.

## Cài workflow

1. Thay tệp cũ trong kho OGIOS-BUILD bằng **.github/workflows/build-3105-midnight-ipa.yml**. Chỉ cần một tệp này để chạy trên GitHub. Nếu muốn sửa Swift trong kho, hãy giải nén ZIP vào gốc kho và giữ cả thư mục ẩn .github cùng tệp Infinity.sources.
2. Commit lên main hoặc master. Mở lần chạy mới **3105 Midnight · Fload Infinity 9.3 · IPA Compact** trong GitHub Actions. Có thể chọn Run workflow trên nhánh đã cập nhật. Re-run của lần trước vẫn sử dụng bản cũ.
3. Tải **3105-Infinity-IPA** ở Artifacts rồi giải nén để lấy **MidnightInfinity.ipa**. IPA tạo ra chưa ký. Cần ký hợp lệ trước khi cài đặt. Nếu lỗi, xem bước đầu tiên gặp lỗi và tải **3105-Infinity-build-log**.

Ứng dụng có định danh riêng **com.tuan2319v.midnight.infinity**. Dữ liệu, bản sao gốc và quyền thư mục trong ứng dụng khác không tự chuyển sang bản này. Giữ bản cũ và xuất những tệp cần thiết trước khi thay đổi cài đặt.

## Dán và khôi phục Avatar

Đường dẫn bạn yêu cầu là **com.garena.ffvn/Documents/contcache/compulsory/ios/gameassetbundles/avatar**. Đây là đường dẫn tương đối trong vùng được cấp quyền. iOS thường ẩn dữ liệu riêng của game. 3105 Infinity chỉ làm việc với vị trí mà ứng dụng Tệp của iOS cho phép chọn và ghi. Một thư mục trùng tên ở vị trí khác không thay đổi dữ liệu game.

1. Trong **3105 → Dữ liệu → Chọn thư mục**, chọn trực tiếp thư mục **avatar** hoặc một thư mục cha trong đường dẫn. App tự tìm các thành phần còn lại bên trong thư mục mà bạn đã cho phép. Nếu có nhiều tệp, chọn đúng tên assetindexer hiện có.
2. Bấm **Nạp từ đích**. Đây là cách để chỉnh đúng phiên bản đang có ở đích. Tên, dữ liệu nguồn và cấu trúc phải khớp. Giới hạn tệp 32 MiB. Có thể bật **Tự ghi khi xuất** nếu muốn app tự sao lưu và dán ngay khi tạo tệp.
3. Mở **Avatar**, **Cơ thể**, **AIM** hoặc **AIM R8** rồi tạo bản xuất. Nếu đã liên kết, bảng xuất tự đọc lại thư mục và hiện tên cùng kích thước tệp. Mở dòng **avatar** để xem đường dẫn thực, các tệp tương thích và SHA-256. Nếu chưa bật tự ghi, nhấn **Dán vào avatar → Sao lưu và dán**. Bản GLB không được dán vào đích này.
4. Đã đóng bảng xuất thì trở lại **3105 → Dữ liệu → Bản vừa tạo**. Bản gần nhất được giữ trong bộ nhớ của phiên. Muốn giữ qua lần mở app sau, lưu tệp ra Tệp hoặc thư mục bản sao. Đổi tên bản chia sẻ không đổi tên đích.
5. Nhấn **Khôi phục bản gốc → Khôi phục và tắt tự ghi** trên bảng xuất hoặc trong Dữ liệu. Sau đó bấm **Nạp từ đích** để chỉnh tiếp từ bản khôi phục. Khi khôi phục thành công, app xóa bản chờ dán khỏi bộ nhớ. Phiên đang chỉnh không bị tự động thay.
6. **Lưu bản gốc ra Tệp** để giữ bản dự phòng ngoài ứng dụng trước khi gỡ app. Bản gốc là nội dung thực có ở đích ngay trước lần dán đầu tiên, kể cả những thay đổi đã có từ trước. Các lần dán sau không thay bản sao ban đầu. Nếu tệp đích bị thay đổi bên ngoài ứng dụng, app sẽ dừng ghi và khôi phục để bảo vệ dữ liệu mới.

Nếu thư mục game không xuất hiện trong Tệp, có thể thử quy trình trên bản riêng trong **Trên iPhone → 3105 Infinity → avatar** bằng nút **Dùng bản cục bộ**. Tùy chọn này chỉ làm việc trên bản của 3105.

## Chức năng của Infinity

- **Trang chủ** hiển thị nguồn hiện tại. **Nạp tệp** hỗ trợ assetindexer UnityFS tương thích, kể cả tệp đã sửa và mẫu GLB đã xuất từ app.
- **Avatar**, **AIM**, **AIM R8** và **Cơ thể** dùng chung phiên. Có chỉnh nam nữ, đồng bộ, điều khiển trái phải, tỷ lệ đầu và xương, vị trí điểm gắn, xem 3D, Float32, đọc lại bản xuất và so sánh. Chế độ Lưới cho đầu là thử nghiệm. Kết quả chỉnh dữ liệu không xác nhận tác dụng trong game.
- **Tệp** cho phép duyệt trong vùng được cấp quyền, tìm kiếm, lưu yêu thích, sửa HEX, Float32, plist và văn bản, xem SHA-256, nén ZIP, khôi phục lịch sử. Sửa tay tại đích có thể làm hệ thống bảo vệ Avatar phát hiện xung đột. Muốn quay lại tự ghi, khôi phục phiên bản trước khi sửa tay bằng lịch sử trong mục Thông tin của tệp.
- **Nguồn** dùng cho nguồn cục bộ, mẫu và so sánh. **Đã lưu** mở thư viện các bản xuất và bản sao lưu.
- **Cài đặt** gồm chọn màu, nhạc nền của bạn, thời tiết, FPS giao diện, IDFV và gửi cấu hình giữa hai thiết bị. Nhạc mặc định tắt. Chọn bài trong Tệp, hoặc đặt một tệp InfintyMusic.mp3, InfintyMusic.m4a hay InfintyMusic.wav ở gốc kho trước khi build. Không có bài nhạc đóng gói sẵn.

## Cấu trúc nguồn và giới hạn

Bản tích hợp dùng giao diện, bố cục tab, thanh bên và logo Midnight từ bộ overrides bạn gửi, với một target SwiftUI riêng. Giữ những chức năng Infinity và các thao tác tệp thông thường. Workflow không tải dự án hệ thống bên ngoài, không chứa thành phần vượt sandbox, không tự quét vùng riêng của app khác và không tích hợp trình cài gói Patch .3105 hay kho gói trực tuyến.

- Mã giao diện chủ nằm trong **overrides/ThreeOneOSFive/ContentView.swift** và **views/**. Chức năng Infinity nằm trong **overrides/ThreeOneOSFive/FloadInfinity/**.
- Mở trên Mac bằng cách chạy hai lệnh sau từ thư mục giải nén.

      xcodegen generate --spec project.yml
      open MidnightInfinity.xcodeproj

- Chọn Team, bundle ID và cấu hình ký phù hợp khi cài từ Xcode. Bản mặc định tắt ký để tạo IPA cho GitHub.
- Nếu kho có **Infinity.sources** đúng phiên bản, workflow dùng các tệp Swift ở đường dẫn trên, gồm Tests. Khi chỉ có một tệp YML, workflow khôi phục bản Swift nhúng sau khi kiểm tra SHA-256. Hai chế độ giữ nguyên danh sách tên tệp. CoreSource cung cấp mã của phần xử lý dữ liệu, Resources cung cấp bộ đã đóng gói cho dự án Xcode. Bản YML tự chứa dùng bộ xử lý nhúng của chính nó.
- Biên dịch bằng Xcode và kiểm tra trên iPhone vẫn cần thực hiện trên môi trường Apple. Không chọn tệp duy nhất chưa có bản sao để thử nghiệm lần đầu.
