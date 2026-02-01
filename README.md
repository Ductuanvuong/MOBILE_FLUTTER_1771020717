# Hệ Thống Quản Lý CLB Pickleball

**Sinh viên:** Vương Đức Tuấn  
**MSSV:** 1771020717  
**Lớp:** CNTT 17-08

---

## Demo Trực Tuyến

- **Frontend:** https://pcm-frontend-v2.vercel.app
- **Backend API:** https://pcm-backend-717-latest.onrender.com/swagger
- **Docker:** https://hub.docker.com/r/ngocmi/pcm-backend-717

**Tài khoản demo:**
- Admin: `admin@pcm.com` / `Admin@123`
- Member: `member1@pcm.com` / `Member@123`

---

## Công Nghệ

**Backend:**
- ASP.NET Core 8.0 Web API
- Entity Framework Core (SQLite)
- JWT Authentication
- SignalR (Realtime)
- Docker

**Frontend:**
- Flutter 3.x (Mobile & Web)
- Provider (State Management)
- Dio (HTTP Client)
- SignalR Client

---

## Cấu Trúc

```
MOBILE_FLUTTER_1771020717/
├── Backend/              # ASP.NET Core API
│   ├── Controllers/      # API Controllers
│   ├── Models/           # Entity Models (717_*)
│   ├── Data/             # DbContext & Seeder
│   └── Dockerfile
├── Frontend/             # Flutter App
│   ├── lib/
│   │   ├── models/
│   │   ├── providers/
│   │   ├── screens/
│   │   └── services/
│   └── pubspec.yaml
└── README.md
```

---

## Chạy Local

### Backend
```bash
cd Backend
dotnet restore
dotnet run
# API: http://localhost:5001
# Swagger: http://localhost:5001/swagger
```

### Frontend
```bash
cd Frontend
flutter pub get
flutter run -d chrome
```

### Build APK
```bash
cd Frontend
flutter build apk --release
# Output: Frontend/build/app/outputs/flutter-apk/app-release.apk
```

---

## Chức Năng

✅ Đăng ký/Đăng nhập (JWT)  
✅ Quản lý thành viên (4 hạng: Standard, Silver, Gold, Diamond)  
✅ Quản lý sân pickleball  
✅ Đặt sân và thanh toán qua ví  
✅ Tổ chức giải đấu  
✅ Ví điện tử & nạp tiền  
✅ Dashboard admin với biểu đồ  
✅ Thông báo realtime (SignalR)  
✅ Theme sáng/tối  

---

## Database

**Tables với prefix `717_`:**
- `717_Members` - Thành viên
- `717_Courts` - Sân
- `717_Bookings` - Đặt sân
- `717_Tournaments` - Giải đấu
- `717_WalletTransactions` - Giao dịch
- `717_News` - Tin tức
- `717_Notifications` - Thông báo

---

## Deployment

**Backend (Render.com):**
```bash
docker build -t ngocmi/pcm-backend-717:latest .
docker push ngocmi/pcm-backend-717:latest
```

**Frontend (Vercel):**
```bash
flutter build web --release
cd build/web
npx vercel --prod
```

---

## API Endpoints

- `POST /api/auth/login` - Đăng nhập
- `GET /api/members` - Danh sách thành viên
- `GET /api/courts` - Danh sách sân
- `POST /api/bookings` - Đặt sân
- `GET /api/tournaments` - Giải đấu
- `POST /api/wallet/deposit` - Nạp tiền
- `GET /api/admin/dashboard` - Dashboard

**Chi tiết:** https://pcm-backend-717-latest.onrender.com/swagger

---

## Lưu Ý

- Render free tier: Backend "ngủ" sau 15 phút, cần 30-60s để khởi động lại
- Database SQLite được tạo tự động khi chạy backend lần đầu
- Dữ liệu mẫu được seed tự động

---

**Cảm ơn thầy/cô!** 🎉