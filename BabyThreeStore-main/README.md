# BabyThreeStore - Cửa hàng đồ chơi Baby Three, Labubu, Jellycat

## Cài đặt và cấu hình

### 1. Clone repository
```bash
git clone https://github.com/DoLyHoangNam/WebBabyThree.git
cd WebBabyThree
```

### 2. Cấu hình cơ sở dữ liệu
- Sử dụng file `Databb3_fixed.sql` để tạo database
- Cập nhật connection string trong `appsettings.json`

### 3. Cấu hình Authentication (Tùy chọn)
Để sử dụng Google/Facebook login, tạo file `appsettings.Development.json` với nội dung:

```json
{
  "Authentication": {
    "Google": {
      "ClientId": "YOUR_GOOGLE_CLIENT_ID",
      "ClientSecret": "YOUR_GOOGLE_CLIENT_SECRET"
    },
    "Facebook": {
      "AppId": "YOUR_FACEBOOK_APP_ID",
      "AppSecret": "YOUR_FACEBOOK_APP_SECRET"
    }
  }
}
```

**Lưu ý:** Không commit file chứa secrets lên Git!

### 4. Chạy ứng dụng
```bash
dotnet restore
dotnet run
```

## Tính năng chính
- ✅ Quản lý sản phẩm Baby Three, Labubu, Jellycat
- ✅ Hệ thống giỏ hàng và thanh toán
- ✅ Quản lý đơn hàng và vận chuyển
- ✅ Hệ thống đánh giá và review
- ✅ Quản lý khuyến mãi
- ✅ Dashboard quản trị

## Cấu trúc database
- **Users**: Quản lý người dùng và phân quyền
- **Products**: Danh mục sản phẩm với hình ảnh
- **Orders**: Quản lý đơn hàng và chi tiết
- **Cart**: Giỏ hàng người dùng
- **Reviews**: Đánh giá sản phẩm
- **Promotions**: Khuyến mãi và giảm giá

## Bảo mật
- File `appsettings.Development.json` đã được loại trừ khỏi Git
- Sử dụng placeholder cho các thông tin nhạy cảm
- Không commit secrets lên repository
