# Dự án: Cấu hình Game Đố Vui (Flutter)

Đây là một ứng dụng Flutter đơn giản cho phép người dùng quản lý các cài đặt trong trò chơi. Dự án tập trung vào việc xây dựng giao diện người dùng và lưu trữ dữ liệu cấu hình cục bộ.

## Các tính năng chính
- **Âm thanh**: Cho phép bật/tắt âm thanh trò chơi.
- **Điểm cao nhất**: Hiển thị điểm số cao nhất mà người chơi đạt được.
- **Tự động lưu**: Tùy chọn tự động lưu tiến trình game.
- **Âm lượng (Volume)**: Điều chỉnh mức độ âm thanh bằng thanh trượt (Slider).
- **Lưu trữ dữ liệu**: Sử dụng thư viện `shared_preferences` để lưu lại các lựa chọn của người dùng ngay cả khi đóng ứng dụng.

## Công nghệ sử dụng
- **Ngôn ngữ**: Dart
- **Framework**: Flutter
- **Thư viện**: `shared_preferences` để lưu trữ dữ liệu local.

## Cách chạy dự án
1. Đảm bảo bạn đã cài đặt Flutter SDK.
2. Clone dự án này về máy.
3. Chạy lệnh `flutter pub get` để tải các thư viện cần thiết.
4. Chạy ứng dụng bằng lệnh `flutter run`.

## Giao diện
Ứng dụng bao gồm một màn hình `SettingsScreen` với các điều khiển trực quan như Checkbox, Slider và Button.
