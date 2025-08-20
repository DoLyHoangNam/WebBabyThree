
CREATE TABLE [dbo].[Roles] (
    [role_id] INT IDENTITY(1,1) PRIMARY KEY,  
    [role_name] NVARCHAR(100) NOT NULL,       
    [description] NVARCHAR(255) NULL,         
    [created_at] DATETIME DEFAULT GETDATE(),  
    [updated_at] DATETIME DEFAULT GETDATE()   
);
INSERT INTO Roles (role_name, description) VALUES 
(N'Quản trị viên', N'Người quản lý hệ thống, có quyền cao nhất.'),
(N'Nhân viên', N'Nhân viên làm việc trong cửa hàng.'), 
(N'Khách hàng', N'Người mua hàng từ cửa hàng.');

CREATE TABLE [dbo].[Users] (
    [user_id] INT IDENTITY(1,1) PRIMARY KEY,       
    [full_name] NVARCHAR(100) NULL,                
    [email] NVARCHAR(100) UNIQUE NULL,             
    [password_hash] NVARCHAR(255) NULL,            
    [phone] NVARCHAR(15) NULL,                     
    [address] NVARCHAR(MAX) NULL,                  
    [created_at] DATETIME DEFAULT GETDATE(),       
    [role_id] INT NULL,                            
    CONSTRAINT FK_Users_Role FOREIGN KEY (role_id) REFERENCES [dbo].[Roles]([role_id]) 
);
INSERT INTO Users (full_name, email, password_hash, phone, address, role_id) VALUES 
(N'Nguyễn Văn Giang', 'nguyenvangiang@example.com', 'hashedpassword1', '0123456789', N'Hà Nội, Việt Nam',2),
(N'Trần Thị Thắm', 'tranthitham@example.com', 'hashedpassword2', '0987654321', N'Thành phố Hồ Chí Minh, Việt Nam',2),
(N'Lê Văn Dương', 'levanduong@example.com', 'hashedpassword3', '0345678912', N'Đà Nẵng, Việt Nam',3),
(N'Phạm Thị Dung', 'phamthidung@example.com', 'hashedpassword4', '0567891234', N'Hải Phòng, Việt Nam',3),
(N'Bùi Văn Dũng', 'buivandung@example.com', 'hashedpassword5', '0789123456', N'Cần Thơ, Việt Nam',3),
(N'Hoàng Thị Hậu', 'hoangthihau@example.com', 'hashedpassword6', '0891234567', N'Nha Trang, Việt Nam',3),
(N'Đặng Văn Hưng', 'dangvanhung@example.com', 'hashedpassword7', '0912345678', N'Huế, Việt Nam',3),
(N'Ngô Thị Hương', 'ngothihuong@example.com', 'hashedpassword8', '0934567891', N'Vũng Tàu, Việt Nam',3),
(N'Vũ Văn Sơn', 'vuvanson@example.com', 'hashedpassword9', '0956789123', N'Quảng Ninh, Việt Nam',3),
(N'Đỗ Lâm trang', 'tranglam@example.com', 'hashedpassword10', '0956789123', N'Tuyên Quang, Việt Nam',1),
(N'Đỗ Thị Nga', 'dothinga@example.com', 'hashedpassword11', '0978912345', N'Thanh Hóa, Việt Nam',3);


CREATE TABLE [dbo].[ShippingAddress] (
    [address_id] INT IDENTITY(1,1) PRIMARY KEY,
    [user_id] INT NOT NULL,
    [address] NVARCHAR(500) NOT NULL,
    CONSTRAINT FK_ShippingAddress_User FOREIGN KEY ([user_id]) REFERENCES [dbo].[Users]([user_id]) ON DELETE CASCADE
);
INSERT INTO ShippingAddress (user_id, address)
VALUES 
(1, N'123 Đường Lê Lợi, Quận 1, TP.HCM'),
(2, N'456 Đường Trần Phú, Hà Đông, Hà Nội'),
(3, N'789 Đường Nguyễn Huệ, Gia Lâm, Bình Thuận'),
(4, N'1011 Đường Hoàng Hoa Thám, Quận Tân Bình, TP.HCM'),
(5, N'1213 Đường Võ Văn Kiệt, Phan Thiết, Bình Dương'),
(6, N'1415 Đường Cách Mạng Tháng 8, Văn Quán, Hà Nội');



CREATE TABLE [dbo].[Categories] (
    [category_id] INT IDENTITY(1,1) PRIMARY KEY,
    [category_name] NVARCHAR(100) NOT NULL UNIQUE
);
INSERT INTO Categories (category_name) VALUES 
('babyThree'), ('labubu'), ('jellyCat');

CREATE TABLE [dbo].[Products] (
    [product_id] INT IDENTITY(1,1) PRIMARY KEY,
    [product_name] NVARCHAR(255) NOT NULL,
    [category_id] INT NOT NULL,
    [price] DECIMAL(10,2) NOT NULL CHECK ([price] >= 0),
    [stock_quantity] INT NOT NULL CHECK ([stock_quantity] >= 0),
    [image_url] VARCHAR(MAX) NULL,
    [description] NVARCHAR(MAX) NULL,
    [created_at] DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_Products_Category FOREIGN KEY ([category_id]) REFERENCES [dbo].[Categories]([category_id]) ON DELETE CASCADE
);

ALTER TABLE [dbo].[Products]
ALTER COLUMN [image_url] VARCHAR(MAX) NULL;

DROP TABLE [dbo].[Products];
INSERT INTO [dbo].[Products] ([product_name], [category_id], [price], [stock_quantity], [image_url], [description]) VALUES
(N'Blindbox Baby Three Gương Thần', 1, 250.00, 100, 'https://bizweb.dktcdn.net/100/467/909/products/z6224955447400-8c8654924d6ec96808def0f5ed449e4d.jpg?v=1736773278460, https://product.hstatic.net/200000685523/product/74cdf835-28b9-4eb1-ae05-be60a66234bd_4e4128012a894dc39c01cd7f71342c92.jpg ', N'Nếu bạn là một tín đồ của Baby Three, chắc chắn không thể bỏ qua Baby Three Gương Thần – một chiếc gương mini siêu dễ thương khiến ai nhìn thấy cũng muốn rinh ngay về nhà. Không chỉ đơn thuần là một chiếc gương cầm tay, nó còn là một món đồ sưu tầm cực chất, vừa tiện lợi vừa mang đậm phong cách cá nhân. Hãy cùng khám phá xem điều gì đã khiến Baby Three Gương trở thành món đồ “must-have” của giới trẻ nhé!'),
(N'Blindbox Baby Three Tây Du Ký', 1, 340.00, 80, 'https://www.fahasa.com/blog/wp-content/uploads/2025/01/baby-three-tay-du-ky.jpg, https://www.fahasa.com/blog/wp-content/uploads/2025/01/bb3-tdk-dai-dien-e1736389289824.webp ', N'Bộ sưu tập Baby Three Tây Du Kí gây ấn tượng mạnh mẽ nhờ sự kết hợp hoàn hảo giữa tinh thần Tây Du Kí và phong cách thiết kế hiện đại. Mỗi sản phẩm trong bộ sưu tập là một tác phẩm nghệ thuật, tái hiện chân thực hình ảnh của các nhân vật huyền thoại'),
(N'Blindbox Baby Three Hải Sản', 1, 240.00, 15, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTiUyUnb9rzVNk22VVX2-ICaC9IGuEYuVY-gg&s, https://product.hstatic.net/200000314529/product/baby_three_hai_san_ocean_chinh_hang_hcm_by_meober_2_c531b08c66114eaf926a7a779fd8cf53_master.jpeg ', N'Là bộ sưu tập các nhân vật mô phỏng những sinh vật biển đáng yêu và đầy màu sắc, được thiết kế trong dạng BLINDBOX, tạo sự bất ngờ thú vị khi mở hộp. Bộ sản phẩm này không chỉ là món đồ chơi giải trí mà còn mang giá trị sưu tập cao. Mỗi nhân vật đại diện cho một loài sinh vật biển như cá, sứa, tôm hùm, cua, hay thậm chí là các sinh vật biển huyền bí'),
(N'Blindbox Baby Three Lucky Cat Zipper Bag Series Mèo thần tài', 2, 450.00, 70, 'https://file.hstatic.net/200000863773/file/462549264-563105009434875-640443_grande.jpg, https://bizweb.dktcdn.net/100/241/553/products/img-20241228-180724.jpg?v=1735384067473 ', N'Điểm đặc biệt thu hút của bộ sưu tập này chính là thiết kế túi zipper nhỏ gọn và tiện dụng. Chiếc túi này không chỉ là chi tiết trang trí mà còn có thể dùng để đựng những vật dụng nhỏ như chìa khóa, tiền xu hay trang sức. Mỗi hộp blindbox được đóng gói kín đáo, tạo nên sự bất ngờ và thú vị cho người chơi khi khám phá nhân vật mèo may mắn bên trong.'),
(N'Blindbox Baby Three Mèo Tỉ Phú', 1, 390.00, 60, 'https://product.hstatic.net/1000202622/product/14_366086bfe8834195bee7aa17ce093a53.png, https://product.hstatic.net/1000202622/product/15_aba7b84e6caa42da87ae60a10880c41c_master.png', N'Đồ chơi thú bông Baby Three mèo tỷ phú là mang đến những bé Baby Three mèo con đáng yêu với chiếc chuông trên cố. Mỗi sản phẩm được làm từ chất liệu cao cấp nên giữ được màu sắc tươi sáng và chi tiết rõ nét. Sản phẩm mang đến sự tò mò và thích thú khi mở hộp chứa những mô hình mèo Baby Three đáng yêu.'),
(N'Blindbox Baby Three V3 mini', 1, 430.00, 120, 'https://down-vn.img.susercontent.com/file/vn-11134207-7ras8-m3u61wy34dkl2b, https://cdn.vuahanghieu.com/unsafe/0x500/left/top/smart/filters:quality(90)/https://admin.vuahanghieu.com/upload/product/2024/12/set-moc-khoa-baby-three-v3-mini-cute-series-blind-box-phoi-mau-676a23d3957de-24122024100035.jpg ', N'Đồ chơi blind box Baby Three V3 mini là một sự kết hợp độc đáo giữa phong cách dễ thương và chủ đề động vật. Với cảm hứng từ những loài vật đáng yêu, từng nhân vật trong bộ sưu tập này đều mang một nét đặc trưng riêng biệt, từ chú thỏ nhí nhảnh, chú voi tinh nghịch đến chú gấu trúc hiền lành,...'),
(N'Blindbox Baby Three Macaron Little Rabbit 2 Macaron V2 ', 1, 350.00, 50, 'https://pos.nvncdn.com/cba2a3-7534/ps/20250220_Eb661hDnPY.jpeg, https://bizweb.dktcdn.net/100/515/274/products/9-881110a5-245e-4f16-9657-22582364b4a1.jpg?v=1740294475250 ', N'Bạn đã sẵn sàng "chìm đắm" vào thế giới ngọt ngào và đáng yêu của những chú thỏ Macaron phiên bản mới nhất chưa? Japan_Orderstore tự hào giới thiệu đến bạn Baby Three Macaron Little Rabbit V2 - tuyệt phẩm túi mù Blindbox đang "gây bão" cộng đồng sưu tầm đồ chơi trên toàn thế giới!'),
(N'Blindbox Baby Three New Year Plush ', 1, 300.00, 40, 'https://down-vn.img.susercontent.com/file/sg-11134201-7rfgu-m3zko82wxvyz36, https://bizweb.dktcdn.net/100/515/274/products/3-86732ea1-1bd1-4bb7-8f4b-04043a9a0288.jpg?v=1737363128977 ', N'Baby Three Tết Mini Blindbox là món quà hoàn hảo để gửi gắm yêu thương và lời chúc tốt đẹp trong dịp đầu năm mới. Với thiết kế dễ thương, màu sắc rực rỡ và ý nghĩa đặc biệt, sản phẩm phù hợp để tặng cho những người thân bên cạnh'),
(N'Blindbox Baby Three Shanghai 400% Limited - 1 Cặp 2 Bé', 1, 2500.00, 20, 'https://popstop.co.nz/wp-content/uploads/2024/11/26361730445427_-pic.png, https://down-vn.img.susercontent.com/file/vn-11134207-7ras8-m20k4bxqrv1ae7 ', N'Baby Three Shanghai 400 không chỉ gây ấn tượng bởi thiết kế độc quyền và giới hạn, mà còn nổi bật với chất liệu cao cấp, mang đến cảm giác sang trọng, bền bỉ và an toàn khi sử dụng.'),
(N'Blindbox Baby Three Valentine 400% - 1 Cặp 2 Bé', 1, 2200.00, 6, 'https://bizweb.dktcdn.net/100/467/909/products/473066683-9816043885079194-84064.jpg?v=1736862832130, https://bizweb.dktcdn.net/100/467/909/products/473154863-9816043921745857-86285-1.jpg?v=1736862832130 ', N'Lễ tình nhân không chỉ là dịp để bày tỏ tình cảm mà còn là cơ hội để tạo nên những kỷ niệm đáng nhớ. Baby Three Valentine 400 – bộ cặp đôi Thỏ và Gấu lãng mạn, được rất nhiều cặp đôi lựa chọn làm quà tặng nhờ vào thiết kế ngọt ngào, ý nghĩa đặc biệt và chất lượng vượt trội.'),
(N'Blindbox Baby Three Cổ tích', 1, 350.00, 90, 'https://bizweb.dktcdn.net/thumb/1024x1024/100/467/909/products/z6204940989624-2d29ee7da0f74243284d8319910db1e5.jpg?v=1736504628183, https://product.hstatic.net/200000159347/product/a557aed685364cd2bf49bba7d7984ee8_a45af2961e3a4a1ebd59bb40c48f6c09_master.jpeg, https://bizweb.dktcdn.net/100/467/909/products/z6211529150318-307b56513f7ce18150e97b28886efaf2.jpg?v=1736504628183 ', N'Bạn có bao giờ mơ được sống trong thế giới cổ tích, nơi có những nàng công chúa xinh đẹp, những chú thỏ tinh nghịch hay những chàng hoàng tử dũng cảm không? Nếu câu trả lời là có, thì Baby Three Cổ Tích chính là chiếc vé đưa bạn vào hành trình diệu kỳ ấy! Với thiết kế siêu đáng yêu, chất liệu cao cấp và đặc biệt là yếu tố blind box đầy bất ngờ, dòng sản phẩm này đang làm mưa làm gió trong giới sưu tầm. Hãy cùng khám phá xem vì sao Baby Three Cổ Tích lại khiến mọi người phát cuồng đến thế nhé!'),
(N'Blindbox Baby Three Big Head', 1, 450.00, 30, 'https://i0.wp.com/4zero.vn/wp-content/uploads/2024/12/80bcace0-ba52-4a13-bf1d-ccafad23ec21.jpg?fit=800%2C800&ssl=1, https://product.hstatic.net/200000314529/product/bb3-dauto-04_6dec02a4379c43189bd1caad5579137b_master.jpeg ', N'Thiết kế đáng yêu, độc đáo: Mỗi nhân vật trong Baby Three Đầu To Big Head Baby Series Art Toy đều mang một vẻ ngoài đáng yêu, kết hợp hài hòa giữa hình ảnh Baby Three kinh điển và các cung hoàng đạo khác nhau. Thiết kế này tạo ra sự thu hút mạnh mẽ đối với những người yêu thích sự dễ thương và độc đáo.'),
(N'Blindbox Baby Three Giáng Sinh', 1, 440.00, 25, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRL7v_1T_cx-vucC0VwRB24drWyfId6WOmO8A&s, https://down-vn.img.susercontent.com/file/vn-11134207-7ras8-m3z2unrxl3bb3b ', N'Quà tặng Giáng sinh lý tưởng cực dễ thương, đáng yêu và tâm lý cho người yêu, bạn gái, vợ yêu, phái nữ, những người yêu thích đam mê sưu tầm thú bông.'),
(N'Blindbox Baby Three Côn Trùng (Tiểu Linh Tinh)', 1, 280.00, 12, 'https://down-vn.img.susercontent.com/file/vn-11134207-7ras8-m4hl3t490b2fa3, https://down-vn.img.susercontent.com/file/vn-11134207-7ras8-m3gd1324ksdxee', N'Với thiết kế đáng yêu và chất lượng vượt trội, Baby Three Côn Trùng Elf Series Tiểu Tinh Linh là món quà hoàn hảo dành cho các bé nhân dịp sinh nhật, lễ tết hay những dịp đặc biệt. Không chỉ mang lại niềm vui cho bé, món quà này còn thể hiện sự quan tâm của người tặng đối với sức khỏe và niềm vui của trẻ nhỏ.'),
(N'Blindbox Baby Three BB3 1000%', 1, 4900.00, 10, 'https://down-vn.img.susercontent.com/file/vn-11134207-7ras8-m2xrito1m18afb, https://www.fahasa.com/blog/wp-content/uploads/2024/12/bb3-1000-gau.webp, https://media.karousell.com/media/photos/products/2024/12/18/baby_three_1000_blindbox_or_ch_1734534176_1b60b60c_progressive.jpg ', N'Baby Three 1000% Big Plush Animal Series BlindBox được thiết kế với hình dáng của chú thỏ Lily – một nhân vật đáng yêu đến từ thị trấn thỏ huyền ảo. Thiết kế này không chỉ thu hút trẻ nhỏ mà còn tạo ra sự gắn kết giữa bé và thú nhồi bông, biến Lily trở thành một người bạn thân thiết, đồng hành trong những câu chuyện và trò chơi tưởng tượng của bé. Đôi mắt tròn xoe, đôi tai dài mềm mại và nụ cười thân thiện của Lily khiến bé cảm thấy vui vẻ và ấm áp mỗi khi chơi đùa.'),
(N'Blindbox Baby Three 12 cung hoàng đạo', 1, 380.00, 20, 'https://ktsneaker.com/upload/product/12chd-0-9964.jpg, https://footgearh.vn/thumbs/500x500x2/upload/product/z61008941252075f5fecb576d3c292a531b4cd3b60c170-7620.jpg ', N'Với kích thước vừa vặn, Baby Three 12 Cung Hoàng Đạo rất dễ dàng để bé mang theo mọi lúc, mọi nơi. Bé có thể ôm Thỏ khi đi ngủ, mang theo khi ra ngoài hay thậm chí khi đi du lịch. Nhờ thiết kế gọn nhẹ,  không chỉ là người bạn chơi đùa tại nhà mà còn là người đồng hành trong mọi chuyến đi của bé.'),
(N'Blindbox Baby Three Thỏ Thị Trấn', 1, 420.00, 60, 'https://bizweb.dktcdn.net/100/467/909/products/z5959806389478-20a9ea586cf14b8a720a5b5d58b1f6df.jpg?v=1730201311860, https://bitz-buttons.com/cdn/shop/files/F7098D9F52B94B44A60FAFCCFE556CD5_1200x1200.jpg?v=1737573379 ', N'Là món quà hoàn hảo dành cho các bé yêu thích sự mềm mại và dễ thương. Lấy cảm hứng từ một thị trấn thỏ huyền ảo, chú thỏ Lily không chỉ là một thú nhồi bông mà còn là người bạn thân thiết, đồng hành cùng bé trong những chuyến phiêu lưu tưởng tượng.'),
(N'Blindbox Baby Three 12 Con Giáp', 1, 450.00, 200, 'https://product.hstatic.net/200000314529/product/12cg10_17d3b71d2e2e4500b0556bd7510720ab_master.jpeg, https://sieuthidaisymart.com/wp-content/uploads/2024/12/baby-three-12-con-giap-2.jpg, https://bizweb.dktcdn.net/100/241/553/products/9ad7bfdb07f7eda95697c33f280522e8.jpg?v=1732028502297 ', N'Thiết kế đáng yêu, độc đáo: Mỗi nhân vật trong Baby Three 12 Con Giáp Zodiac Chinese Series đều mang một vẻ ngoài đáng yêu, kết hợp hài hòa giữa hình ảnh Baby Three kinh điển và các cung hoàng đạo khác nhau. Thiết kế này tạo ra sự thu hút mạnh mẽ đối với những người yêu thích sự dễ thương và độc đáo..'),
(N'Blindbox Baby Three Mầm Non', 1, 250.00, 45, 'https://down-vn.img.susercontent.com/file/vn-11134207-7ras8-m2o5xxn5m7ju9e, https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTfpNgelN2LYcYgcyfYD2Q2XE4tmU0_fTTtX-IDZAtjdnj-7Rowlq4K2K7OL_483ccE34A&usqp=CAU ', N'Baby Three Mầm Non Fairy Tale Kindergarten Series là một bộ sưu tập đồ chơi nhồi bông lớn, dễ thương với hình dáng nhiều nhân vật như khủng long, mèo, chó, gấu trúc, v.v.. Đây là phiên bản có chủ đề về bữa tiệc động vật đại dương, với thiết kế đáng yêu và chất liệu mềm mại là sự hấp dẫn của Baby Three Elf.'),
(N'Blindbox Baby Three 400% V2', 1, 800.00, 70, 'https://sieuthidaisymart.com/wp-content/uploads/2024/12/baby-three-400-v2-10.jpg, https://file.hstatic.net/200000863773/file/baby-three-400-v2-2_grande.jpg ', N'Hộp mù vẫn nguyên seal từ hộp tới túi, nhưng vì không đi theo stack như các phiên bản bé hơn chính vì thế khi bạn mua từ 2 hộp sẽ có khả năng bị trùng. Bán ẽ ngầu nhiên nhận được 1 trong 10 phiên bản cơ bản ( nhiều hơn v1 2 mẫu cơ bản và sẽ có 1 mẫu secret cực hiếm và 3 mẫu secret box) bao gồm: chó, sói, vịt, ếch, thỏ, gấu trúc, gấu tuyết, hải ly, lợn, rái cá.Các phiên bản thường và secret box đều có tỉ lệ xuất hiện như nhau là 8.3 %, đặc điểm secret box là sẽ có tài dài hơn. Một phiên bản hiếm tỉ lệ 2% xuất hiện.'),
(N'Blossom Bunny Jellycat ', 3, 1490.00, 15, 'https://cdn11.bigcommerce.com/s-e66ltxu1n1/images/stencil/1000w/products/1674/23990/BMP3MS_4__09795.1734429884.jpg?c=1, https://cdn11.bigcommerce.com/s-fz2bnmwg7y/images/stencil/1000w/products/4098/119841/BMP3MS_2__57935.1734429899.jpg?c=1 ', N'Thỏ Bông Bashful Bunny nổi bật với thiết kế hình chú thỏ dễ thương cùng chất liệu nhẹ, êm mang đến trải nghiệm thú vị khi sử dụng. Các sản phẩm của thương hiệu Jelly Cat đã được chứng nhận về tiêu chuẩn an toàn của Liên minh châu Âu EU.'),
(N'Jellycat Bashful Bunny với Cây Giáng Sinh', 3, 1340.00, 15, 'https://www.glab.vn/storage/products/2024/11/27/6746cf970b9c4.jpg, https://89main.ca/cdn/shop/files/JL-BB6PR-Jellycat-Bashful-Bunny-With-Present-WEB-2_800x.png?v=1729995462 ', N'Thỏ Bashful Bunny được làm từ chất liệu mềm mại và an toàn, rất thích hợp cho trẻ nhỏ và những ai yêu thích thú nhồi bông. Với đôi tai dài và khuôn mặt đáng yêu, thỏ sẽ là người bạn đồng hành tuyệt vời trong những buổi tiệc Giáng sinh.'),
(N'Jellycat Bashful Stardust Bunny', 3, 1200.00, 300, 'https://www.sillymillymoo.com.au/media/catalog/product/cache/ea18c711f048896d87218c35b0972266/s/t/stardust-bas3sd.jpg, https://cdn11.bigcommerce.com/s-e66ltxu1n1/images/stencil/1000w/products/365/16482/BAS3SD_3__33749.1727975319.jpg?c=1  ', N'Jellycat Bashful Stardust Bunny là một trong những món đồ chơi mềm mại và dễ thương nổi tiếng đến từ thương hiệu Jellycat. Với thiết kế hình dáng chú thỏ dễ thương, Bashful Stardust Bunny có lớp vải bông mềm mại, mang lại cảm giác êm ái và thoải mái cho người sử dụng.'),
(N'Jellycat - Khăn Bashful Bunny', 3, 760.00, 60, 'https://bizweb.dktcdn.net/100/350/142/products/sob444b-01.jpg?v=1698300715147, https://bizweb.dktcdn.net/100/350/142/products/337178-1-900x675-ac1ff4bafc944771c33fc3d800e20efd60899896.jpg?v=1698300715147 ', N'Khăn Bashful Bunny đến từ thương hiệu JELLY CAT nổi bật với hình ảnh chú kỳ lân cùng chất liệu mềm, nhẹ mang đến những trải nghiệm tuyệt vời khi sử dụng.'),
(N'Jellycat - Bashful Unicorn', 3, 1360.00, 60, 'https://bizweb.dktcdn.net/100/350/142/products/bas3uus-01.jpg?v=1698300715473, https://bizweb.dktcdn.net/100/350/142/products/51wsgbl1l8l-ac-sl1500.jpg?v=1698300715473  ', N'Gấu bông Bashful Unicorn nổi bật với thiết kế hình chú kỳ lân cùng chất liệu nhẹ, êm mang đến trải nghiệm thú vị khi sử dụng.'),
(N'Jellycat Medium Bashful Kitty Cat Plush', 3, 1210.00, 60, 'https://images-na.ssl-images-amazon.com/images/I/61GRaHUCyVL.jpg, https://images-na.ssl-images-amazon.com/images/I/61yJFSx47vL.jpg   ', N'Gấu bông Jellycat Bashful Kitty Cat Plush nổi bật với thiết kế hình chú kỳ lân cùng chất liệu nhẹ, êm mang đến trải nghiệm thú vị khi sử dụng.'),
(N'Jellycat Snuggly Bunny Plush ', 3, 560.00, 60, 'https://images-na.ssl-images-amazon.com/images/I/71WjSyULf5L.jpg, https://images-na.ssl-images-amazon.com/images/I/81ERLAEon-L.jpg  ', N'Snuggly Bunny Plush là một món đồ chơi bông dễ thương và ấm áp, mang đến cảm giác gần gũi và thoải mái cho người sử dụng.'),
(N'Labubu Coca Cola The Monsters Vinyl Face', 2, 1100.00, 80, 'https://product.hstatic.net/200000863773/product/remove-bg.ai_1736404837896_ea8c8eb294ee4976a1a3d7058649ed1b_master.png, https://product.hstatic.net/200000863773/product/ban-dung-labubu-coca-cola-the-monsters-vinyl-face-moc-khoa-1_fdec773a45474c42bc78b410cbfb7fb4_master.jpg ', N'Labubu Coca Cola The Monsters Vinyl Face không chỉ là một món đồ chơi mà còn là một tác phẩm nghệ thuật, thể hiện sự sáng tạo và phong cách của người tạo ra. Đây là một món quà hoàn hảo cho những ai yêu thích sự độc đáo và khác biệt.'),
(N'Labubu The Monsters Tasty Macarons Vinyl Face', 2, 1150.00, 55, 'https://product.hstatic.net/200000863773/product/mo-hinh-do-choi-pop-mart-labubu-the-monsters-tasty-macarons-vinyl-face_9a2d4ae2dda44af4a8760188fd9cea54_master.jpg,https://product.hstatic.net/200000863773/product/-hinh-do-choi-pop-mart-labubu-the-monsters-tasty-macarons-vinyl-face-1_375dc442b62c4a7ebdd00eab581d5b0d_master.jpg ', N'Labubu The Monsters Tasty Macarons Vinyl Face là một sản phẩm thú vị và đầy màu sắc từ thương hiệu Labubu, nổi bật với thiết kế sáng tạo và phong cách nghệ thuật độc đáo.'),
(N'Labubu Bí Ngô Happy Halloween', 2, 1350.00, 30, 'https://product.hstatic.net/200000863773/product/z5931938448354_727c1c1bf1c236ef211d50030ccb8b00_7749816a2d0f4696926eeab8a23ff3e8_master.jpg, https://product.hstatic.net/200000863773/product/snapedit_1726312267106_cb61fbb2ea3d4655b3952f26562044bd_master.png ', N'Labubu Halloween là một bộ sưu tập độc đáo từ thương hiệu Labubu, mang đến không khí thú vị và huyền bí của mùa lễ hội Halloween. Bộ sưu tập này thường bao gồm các nhân vật quái vật dễ thương được thiết kế đặc biệt cho dịp lễ này, tạo ra những món đồ chơi và trang trí độc đáo.'),
(N'Labubu Hoa Cúc The Monsters Fall in Wild ', 2, 1980.00, 100, 'https://product.hstatic.net/200000726533/product/mo-hinh-labubu-hoa-cuc-the-monsters-fall-in-wild-pop-mart__1__7224a20189104ebdb3ce2c773b612b43_1024x1024.jpg, https://product.hstatic.net/200000726533/product/mo-hinh-labubu-hoa-cuc-the-monsters-fall-in-wild-pop-mart__2__153efdef371a423dae2b60d15c1ff194_1024x1024.jpg', N'Labubu Hoa Cúc là một bộ sưu tập thú vị từ thương hiệu Labubu, kết hợp giữa hình ảnh những nhân vật quái vật dễ thương và vẻ đẹp của hoa cúc. Bộ sưu tập này mang đến cảm giác tươi mới và đầy màu sắc, thể hiện sự sáng tạo độc đáo của nhà thiết kế.'),
(N'Labubu × Pronounce Wings Of Fantasy', 2, 1500.00, 35, 'https://product.hstatic.net/200000863773/product/remove-bg.ai_1729752920051_e2dfa004d9fb451ab64cc06331092093_master.png, https://product.hstatic.net/200000863773/product/abubu-pronounce-wings-of-fantasy-38cm-vinyl-plush-doll-6941848280091-3_f8a35c21d7e84a9f92b0e2433e4f29c7_master.jpg ', N'Labubu × Pronounce Wings Of Fantasy là một bộ sưu tập hợp tác độc đáo giữa thương hiệu Labubu và Pronounce, mang đến những món đồ chơi và sản phẩm thời trang đầy sáng tạo, thể hiện sự kết hợp giữa nghệ thuật và phong cách.'),
(N'Labubu The Monsters Catch Me If You Like Me', 2, 4500.00, 25, 'https://sneakerdaily.vn/wp-content/uploads/2024/07/Pop-Mart-The-Monsters-Catch-Me-If-You-Like-Me-38cm-6951251769872.jpg, https://sneakerdaily.vn/wp-content/uploads/2024/07/Pop-Mart-The-Monsters-Catch-Me-If-You-Like-Me-38cm-6951251769872-1-1.jpg ', N'Búp bê lấy cảm hứng từ các nhân vật trong Vương quốc Quái Vật, với hình dạng là một chú thỏ quái vật có đôi tai dài và hàm răng sắc nhọn. Tuy nhiên, nhân vật này không hề đáng sợ mà vô cùng dễ thương với ngoại hình mũm mĩm, đôi mắt to tròn và nụ cười tinh nghịch.');

select * from Products

DELETE FROM Products;
CREATE TABLE [dbo].[Cart] (
    [product_id] INT NOT NULL,
    [user_id] INT NOT NULL,
    [quantity] INT NOT NULL,
    CONSTRAINT FK_Cart_User FOREIGN KEY ([user_id]) REFERENCES [dbo].[Users]([user_id]) ON DELETE CASCADE,
    CONSTRAINT FK_Cart_Product FOREIGN KEY ([product_id]) REFERENCES [dbo].[Products]([product_id]) ON DELETE CASCADE
);

INSERT INTO [dbo].[Cart] ([product_id], [user_id], [quantity])
VALUES 
(1, 1, 2),
(2, 1, 1),
(3, 2, 3);

CREATE TABLE [dbo].[Reviews] (
    [review_id] INT IDENTITY(1,1) PRIMARY KEY,
    [user_id] INT NOT NULL,
    [product_id] INT NOT NULL,
    [rating] INT NOT NULL,
    [review_text] NVARCHAR(MAX) NULL,
    [created_at] DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_Reviews_User FOREIGN KEY ([user_id]) REFERENCES [dbo].[Users]([user_id]) ON DELETE CASCADE,
    CONSTRAINT FK_Reviews_Product FOREIGN KEY ([product_id]) REFERENCES [dbo].[Products]([product_id]) ON DELETE CASCADE
);
INSERT INTO [dbo].[Reviews] ([user_id], [product_id], [rating], [review_text])
VALUES 
(1, 1, 5, N'Sản phẩm tuyệt vời!, mình bốc trúng síc rịt nè '),
(2, 1, 4, N'Chất lượng tốt, nhưng giao hàng chậm nha.'),
(3, 2, 3, N'Bốc trúng lè khe chứ.'),
(1, 2, 5, N'Tôi rất hài lòng với sản phẩm này!'),
(2, 3, 2, N'Không như mong đợi, lé hết cả hộp'),
(3, 3, 4, N'Rất tốt, sẽ mua lại.'),
(1, 4, 5, N'Mọi thứ đều hoàn hảo!'),
(2, 4, 4, N'Cần cải thiện một chút.'),
(3, 5, 3, N'Tạm được.'),
(1, 5, 5, N'Tôi rất thích!'),
(2, 6, 4, N'Giao hàng nhanh chóng nha, nhưng mà bị móp'),
(3, 6, 3, N'Chưa ưng ý lắm, ko trúng con t thích ròi'),
(1, 7, 5, N'Sản phẩm rất đẹp, chất lượng tốt.'),
(2, 7, 4, N'Đáng giá tiền.'),
(3, 8, 2, N'Tôi không thích sản phẩm này.'),
(1, 8, 3, N'Sản phẩm có thể cải thiện hơn.'),
(2, 9, 5, N'Rất hài lòng!'),
(3, 9, 4, N'Sản phẩm ổn, nhưng có chút thiếu sót.'),
(1, 10, 5, N'Tuyệt vời!'),
(2, 10, 3, N'Cần cải thiện.'),
(3, 1, 4, N'Sản phẩm tốt, nhưng packaging chưa cẩn thận.'),
(1, 12, 5, N'Tôi sẽ giới thiệu cho bạn bè!'),
(2, 13, 2, N'Sản phẩm không như quảng cáo.'),
(3, 14, 4, N'Chất lượng khá ổn.'),
(1, 15, 3, N'Tôi không chắc chắn về sản phẩm này.'),
(2, 16, 5, N'Sản phẩm rất đẹp.'),
(3, 17, 4, N'Tôi sẽ mua lại.'),
(1, 18, 5, N'Sản phẩm tốt nhất tôi từng mua!'),
(2, 19, 3, N'Sản phẩm bình thường vì bốc phải lè khe.'),
(3, 20, 4, N'Tôi khá hài lòng.'),
(1, 21, 4, N'Sản phẩm tốt, nhưng có thể cải thiện.'),
(2, 22, 5, N'Tuyệt vời, rất hài lòng với chất lượng.'),
(3, 23, 4, N'Sản phẩm tốt, sẽ mua thêm cho các con.'),
(1, 24, 5, N'Tôi rất thích sản phẩm này!'),
(2, 25, 3, N'Tạm ổn, đặt mắt về gắn lại cũng đẹp.'),
(3, 26, 4, N'Tôi sẽ giới thiệu cho bạn bè, con t thích lắm nha');

CREATE TABLE [dbo].[Promotions] (
    [promotion_id] INT IDENTITY(1,1) PRIMARY KEY,
    [promotion_name] NVARCHAR(255) NOT NULL,
    [discount_percentage] DECIMAL(5, 2) NOT NULL,
    [discount_amount] DECIMAL(18, 2) NULL ,
    [start_date] DATETIME NOT NULL,
    [end_date] DATETIME NOT NULL,
    [min_order_value] DECIMAL(18, 2) NULL ,
    [max_discount] DECIMAL(18, 2) NULL,
    [created_at] DATETIME DEFAULT GETDATE()
);
-- Nhập dữ liệu vào bảng Promotions
INSERT INTO [dbo].[Promotions] ([promotion_name], [discount_percentage], [discount_amount], [start_date], [end_date], [min_order_value], [max_discount])
VALUES 
(N'Giảm giá mùa hè', 10.00, 50000, '2025-06-01', '2025-06-30', 200000, 100000),
(N'Black Friday', 20.00, NULL, '2025-11-25', '2025-11-30', 300000, 200000);


CREATE TABLE [dbo].[Orders] (
    [order_id] INT IDENTITY(1,1) PRIMARY KEY,
    [user_id] INT NOT NULL,
    [total_amount] DECIMAL(10,2) NOT NULL,
    [status] VARCHAR(20) NOT NULL,
    [created_at] DATETIME DEFAULT GETDATE(),
    [promotion_id] INT NULL,
    CONSTRAINT FK_Orders_User FOREIGN KEY ([user_id]) REFERENCES [dbo].[Users]([user_id]) ON DELETE CASCADE,
	CONSTRAINT FK_Orders_Promotion FOREIGN KEY ([promotion_id]) REFERENCES [dbo].[Promotions]([promotion_id]) ON DELETE SET NULL
);
INSERT INTO Orders (user_id, total_amount, status, promotion_id)
VALUES
(1, 1699.98, 'Confirmed', NULL),
(2, 2499.99, 'Pending', NULL),
(3, 899.99, 'Confirmed', NULL),
(4, 1299.99, 'Confirmed', NULL),
(5, 399.99, 'Overdue', NULL),
(6, 179.99, 'Pending', NULL),
(7, 1099.99, 'Paid', NULL),
(8, 279.99, 'Paid', NULL),
(9, 699.99, 'Pending', NULL),
(10, 249.99, 'Paid', NULL);


CREATE TABLE [dbo].[Invoices] (
    [invoice_id] INT IDENTITY(1,1) PRIMARY KEY,
    [order_id] INT NOT NULL,
    [issued_date] DATETIME DEFAULT GETDATE(),
    [total_amount] DECIMAL(10,2) NOT NULL CHECK ([total_amount] >= 0),
    [payment_status] VARCHAR(20) NOT NULL ,
    CONSTRAINT FK_Invoices_Order FOREIGN KEY ([order_id]) REFERENCES [dbo].[Orders]([order_id]) ON DELETE CASCADE
);
INSERT INTO Invoices (order_id, total_amount, payment_status) 
VALUES 
(1, 1699.98, 'paid'),
(2, 2499.99, 'pending'),
(3, 899.99, 'paid'),
(4, 1299.99, 'paid'),
(5, 399.99, 'overdue'),
(6, 179.99, 'pending'),
(7, 1099.99, 'paid'),
(8, 279.99, 'paid'),
(9, 699.99, 'pending'),
(10, 249.99, 'paid');

CREATE TABLE [dbo].[Order_Details] (
    [order_detail_id] INT IDENTITY(1,1) PRIMARY KEY,
    [order_id] INT NOT NULL,
    [product_id] INT NOT NULL,
    [quantity] INT NOT NULL ,
    [price] DECIMAL(10,2) NOT NULL ,
    CONSTRAINT FK_OrderDetails_Order FOREIGN KEY ([order_id]) REFERENCES [dbo].[Orders]([order_id]) ON DELETE CASCADE,
    CONSTRAINT FK_OrderDetails_Product FOREIGN KEY ([product_id]) REFERENCES [dbo].[Products]([product_id]) ON DELETE CASCADE
);

INSERT INTO Order_Details (order_id, product_id, quantity, price) 
VALUES 
(1, 1, 1, 250.00),
(1, 4, 2, 450.00),
(2, 2, 1, 340.00),
(3, 6, 1, 430.00),
(4, 8, 1, 300.00),
(5, 5, 1, 390.00),
(6, 3, 1, 240.00),
(7, 7, 1, 350.00),
(8, 10, 1, 2200.00),
(9, 9, 1, 2500.00),
(10, 4, 1, 450.00);


CREATE TABLE [dbo].[Payments] (
    [payment_id] INT IDENTITY(1,1) PRIMARY KEY,
    [order_id] INT NOT NULL,
    [payment_method] VARCHAR(20) NOT NULL ,
    [payment_status] VARCHAR(20) NOT NULL ,
    [transaction_id] VARCHAR(100) NULL,
    [created_at] DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_Payments_Order FOREIGN KEY ([order_id]) REFERENCES [dbo].[Orders]([order_id]) ON DELETE CASCADE
);
INSERT INTO Payments (order_id, payment_method, payment_status, transaction_id)
VALUES 
(1, 'Credit Card', 'Paid', 'TXN001'),
(2, 'PayPal', 'Pending', 'TXN002'),
(3, 'Bank Transfer', 'Paid', 'TXN003'),
(4, 'Credit Card', 'Paid', 'TXN004'),
(5, 'Cash', 'Overdue', NULL);

CREATE TABLE [dbo].[Shipping_Providers] (
    [provider_id] INT IDENTITY(1,1) PRIMARY KEY,
    [provider_name] NVARCHAR(255) NOT NULL,
    [contact_info] NVARCHAR(255) NULL,
    [tracking_url] NVARCHAR(255) NULL
);

INSERT INTO [dbo].[Shipping_Providers] ([provider_name], [contact_info], [tracking_url])
VALUES 
(N'VNPost', N'1900 545 567', N'https://vnpost.vn/tracking'),
(N'Giao hàng nhanh', N'1900 636 668', N'https://ghn.vn/tracking');

CREATE TABLE [dbo].[Shipments] (
    [shipment_id] INT IDENTITY(1,1) PRIMARY KEY,
    [order_id] INT NOT NULL,
    [provider_id] INT NOT NULL,
    [tracking_number] NVARCHAR(50) NOT NULL,
    [status] VARCHAR(20) NOT NULL,
    [estimated_delivery] DATE NULL,
    [actual_delivery] DATE NULL,
    [created_at] DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_Shipments_Order FOREIGN KEY ([order_id]) REFERENCES [dbo].[Orders]([order_id]) ON DELETE CASCADE,
    CONSTRAINT FK_Shipments_Provider FOREIGN KEY ([provider_id]) REFERENCES [dbo].[Shipping_Providers]([provider_id]) ON DELETE CASCADE
);
INSERT INTO [dbo].[Shipments] ([order_id], [provider_id], [tracking_number], [status], [estimated_delivery])
VALUES 
(1, 1, N'VN123456789', N'Đang vận chuyển', '2025-06-10'),
(2, 2, N'GHN987654321', N'Đã giao hàng', '2025-06-12');

