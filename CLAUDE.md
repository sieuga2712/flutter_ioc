# Flutter IOC — Project Rules

## Architecture

- Feature First: mỗi tính năng nằm trong `features/<name>/` với các sub-folder `pages/`, `providers/`, `services/`
- State management: Riverpod (`flutter_riverpod`)
- Routing: go_router — không dùng `Navigator` trực tiếp
- Networking: Dio singleton qua `DioClient` tại `core/network/dio_client.dart`
- Local storage: `LocalStorage` static API tại `core/storage/local_storage.dart`
- Tránh `StatefulWidget` trừ khi cần quản lý lifecycle hoặc `TextEditingController`

## Folder Structure

```
lib/
  core/
    router/       # app_router.dart — định nghĩa toàn bộ route
    network/      # dio_client.dart — Dio singleton
    storage/      # local_storage.dart — SharedPreferences wrapper
    theme/        # (chưa dùng)
  features/
    auth/
      pages/      # login_page.dart
      providers/  # (chưa dùng)
      services/   # (chưa dùng)
    dashboard/
      pages/      # home_page.dart
  shared/
    widgets/      # widget dùng chung
```

## Routing

- Route `/login` → `LoginPage`
- Route `/home` → `HomePage`
- App khởi động tại `/login`

## Packages

| Package | Mục đích |
|---|---|
| flutter_riverpod | State management |
| go_router | Routing |
| dio | HTTP client |
| shared_preferences | Local storage |

## Mock Credentials (Login)

- Username: `admin`
- Password: `123456`

## Naming

- File: `snake_case.dart`
- Class: `PascalCase`
- Provider: `camelCaseProvider`

## Code Style

- Không comment trừ khi lý do không rõ ràng
- Không duplicate widget
- Không tối ưu sớm
- Không thêm package khi chưa được yêu cầu

## UI

- Dark mode ưu tiên (chưa implement)
- Responsive (chưa implement)
- Không làm đẹp ở giai đoạn foundation

## Workflow

- Làm từng bước theo yêu cầu
- Không tạo tính năng ngoài yêu cầu
- Không thêm error handling cho case không thể xảy ra
- Validate chỉ tại system boundary (user input, external API)

## Giai đoạn hiện tại

App Foundation — đã hoàn thành:
- [x] Routing
- [x] Login (mock)
- [x] Network (Dio singleton)
- [x] Local Storage
- [x] App Startup

Chưa làm:
- [ ] Dashboard
- [ ] API thật
- [ ] Auth flow hoàn chỉnh (token, refresh)
- [ ] Theme (dark mode)
