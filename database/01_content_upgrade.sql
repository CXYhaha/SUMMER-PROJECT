-- ============================================================
-- 网上电商平台：数据库内容升级脚本
-- 适用数据库：springboot707pd / MySQL 8.x
-- 说明：可重复执行；不会删除用户、订单、地址、收藏或购物车数据。
-- 执行前建议在 MySQL Workbench 中再次导出完整数据库备份。
-- ============================================================

SET NAMES utf8mb4;
USE springboot707pd;

START TRANSACTION;

-- ------------------------------------------------------------
-- 1. 商品分类：保留原 ID，替换模板名称，并新增 3 个分类
-- ------------------------------------------------------------
INSERT INTO shangpinleixing (id, addtime, shangpinleixing) VALUES
  (21, DATE_SUB(NOW(), INTERVAL 4 DAY), '美食餐饮'),
  (22, DATE_SUB(NOW(), INTERVAL 4 DAY), '智能家电'),
  (23, DATE_SUB(NOW(), INTERVAL 3 DAY), '时尚服饰'),
  (24, DATE_SUB(NOW(), INTERVAL 3 DAY), '数码电子'),
  (25, DATE_SUB(NOW(), INTERVAL 2 DAY), '箱包配饰'),
  (26, DATE_SUB(NOW(), INTERVAL 2 DAY), '图书阅读'),
  (27, DATE_SUB(NOW(), INTERVAL 1 DAY), '家居生活'),
  (28, DATE_SUB(NOW(), INTERVAL 1 DAY), '运动户外'),
  (29, NOW(), '美妆个护')
ON DUPLICATE KEY UPDATE
  addtime = VALUES(addtime),
  shangpinleixing = VALUES(shangpinleixing);

-- ------------------------------------------------------------
-- 2. 商品信息：现有 6 件商品升级，新增 12 件商品，共 18 件
--
-- 图片约定：
-- 31-36 继续使用项目原有图片；37-48 使用下一阶段待下载图片。
-- 将图片放入 src/main/resources/static/upload 后重新打包即可。
-- ------------------------------------------------------------
INSERT INTO shangpinxinxi
  (id, addtime, shangpinbianhao, shangpinmingcheng, shangpinleixing,
   tupian, shangpinxiangqing, clicktime, price)
VALUES
  (31, DATE_SUB(NOW(), INTERVAL 4 DAY), 'SP2026001', '日式照烧三文鱼便当', '美食餐饮',
   '/springboot707pd/upload/shangpinxinxi_tupian1.jpg',
   '精选三文鱼搭配米饭、天妇罗和时蔬，荤素均衡，加热即食。适合作为工作日午餐或轻松晚餐。', DATE_SUB(NOW(), INTERVAL 1 DAY), 36.80),

  (32, DATE_SUB(NOW(), INTERVAL 4 DAY), 'SP2026002', '4K超薄全面屏电视', '智能家电',
   '/springboot707pd/upload/shangpinxinxi_tupian2.jpg',
   '高清全面屏设计，支持智能互联、无线投屏和多种影音应用，画面清晰自然，适合家庭客厅观影。', DATE_SUB(NOW(), INTERVAL 2 DAY), 3299.00),

  (33, DATE_SUB(NOW(), INTERVAL 3 DAY), 'SP2026003', '法式轻盈无袖雪纺衫', '时尚服饰',
   '/springboot707pd/upload/shangpinxinxi_tupian3.jpg',
   '采用轻盈垂感面料与简约无袖剪裁，清爽透气，适合夏季通勤、约会和日常休闲穿搭。', NOW(), 129.00),

  (34, DATE_SUB(NOW(), INTERVAL 3 DAY), 'SP2026004', 'Mate系列智能手机', '数码电子',
   '/springboot707pd/upload/shangpinxinxi_tupian4.jpg',
   '大屏智能手机，兼顾影像、性能与续航，支持快速充电和多任务处理，满足日常娱乐与移动办公需求。', DATE_SUB(NOW(), INTERVAL 1 DAY), 4299.00),

  (35, DATE_SUB(NOW(), INTERVAL 2 DAY), 'SP2026005', '菱格链条通勤单肩包', '箱包配饰',
   '/springboot707pd/upload/shangpinxinxi_tupian5.jpg',
   '经典菱格纹搭配金属链条，内部空间分区合理，可收纳手机、钱包和随身用品，适合通勤与日常出行。', NOW(), 399.00),

  (36, DATE_SUB(NOW(), INTERVAL 2 DAY), 'SP2026006', '《所谓情商高》沟通指南', '图书阅读',
   '/springboot707pd/upload/shangpinxinxi_tupian6.jpg',
   '围绕沟通表达、情绪管理和人际协作展开，通过生活化案例提供可操作的方法，适合职场与日常阅读。', DATE_SUB(NOW(), INTERVAL 2 DAY), 49.80),

  (37, DATE_SUB(NOW(), INTERVAL 2 DAY), 'SP2026007', '智能降噪蓝牙耳机', '数码电子',
   '/springboot707pd/upload/product_07_earbuds.jpg',
   '支持主动降噪、通透模式和双设备连接，佩戴轻盈稳固，充电盒可提供长时间续航，适合通勤与运动。', NOW(), 699.00),

  (38, DATE_SUB(NOW(), INTERVAL 2 DAY), 'SP2026008', '多功能破壁料理机', '智能家电',
   '/springboot707pd/upload/product_08_blender.jpg',
   '集豆浆、果汁、浓汤和预约功能于一体，配备高转速电机与易清洗杯体，满足家庭日常料理需求。', NOW(), 499.00),

  (39, DATE_SUB(NOW(), INTERVAL 1 DAY), 'SP2026009', '北欧陶瓷早餐杯', '家居生活',
   '/springboot707pd/upload/product_09_mug.jpg',
   '简约北欧造型搭配温润釉面，杯口圆润、握持舒适，适合咖啡、牛奶和日常饮水。', NOW(), 69.00),

  (40, DATE_SUB(NOW(), INTERVAL 1 DAY), 'SP2026010', '纯棉亲肤四件套', '家居生活',
   '/springboot707pd/upload/product_10_bedding.jpg',
   '选用柔软透气的纯棉面料，触感细腻，包含床单、被套和两个枕套，适合四季使用。', NOW(), 329.00),

  (41, DATE_SUB(NOW(), INTERVAL 1 DAY), 'SP2026011', '轻量防泼水双肩包', '箱包配饰',
   '/springboot707pd/upload/product_11_backpack.jpg',
   '采用轻量防泼水面料，设有电脑夹层和多功能收纳空间，背负舒适，适合通勤、上课与短途出行。', NOW(), 259.00),

  (42, DATE_SUB(NOW(), INTERVAL 1 DAY), 'SP2026012', '城市通勤休闲跑鞋', '运动户外',
   '/springboot707pd/upload/product_12_shoes.jpg',
   '轻量鞋身搭配缓震中底，鞋面透气，兼顾日常步行、慢跑与通勤场景。', NOW(), 399.00),

  (43, DATE_SUB(NOW(), INTERVAL 1 DAY), 'SP2026013', '防滑加厚瑜伽垫套装', '运动户外',
   '/springboot707pd/upload/product_13_yoga_mat.jpg',
   '加厚高密度垫体具有良好回弹和防滑表现，配套收纳带，适合瑜伽、拉伸与居家训练。', NOW(), 159.00),

  (44, NOW(), 'SP2026014', '氨基酸温和洁面乳', '美妆个护',
   '/springboot707pd/upload/product_14_cleanser.jpg',
   '采用温和清洁配方，泡沫细腻，能够清洁面部污垢与多余油脂，洗后清爽不紧绷。', NOW(), 89.00),

  (45, NOW(), 'SP2026015', '补水修护面膜套装', '美妆个护',
   '/springboot707pd/upload/product_15_mask.jpg',
   '轻薄膜布贴合面部，精华液清爽易吸收，帮助改善干燥状态，适合日常补水护理。', NOW(), 119.00),

  (46, NOW(), 'SP2026016', '精品挂耳咖啡礼盒', '美食餐饮',
   '/springboot707pd/upload/product_16_coffee.jpg',
   '精选多种风味咖啡豆，经研磨后独立包装，冲泡方便，适合办公室、旅行或节日赠礼。', NOW(), 99.00),

  (47, NOW(), 'SP2026017', '三模无线机械键盘', '数码电子',
   '/springboot707pd/upload/product_17_keyboard.jpg',
   '支持有线、蓝牙与无线三种连接方式，键位布局紧凑，触发手感稳定，适合办公与娱乐。', NOW(), 359.00),

  (48, NOW(), 'SP2026018', '复古护眼阅读台灯', '家居生活',
   '/springboot707pd/upload/product_18_desk_lamp.jpg',
   '复古造型搭配柔和照明，可调节亮度与照射角度，适合书桌阅读、学习和卧室氛围照明。', NOW(), 199.00)
ON DUPLICATE KEY UPDATE
  addtime = VALUES(addtime),
  shangpinbianhao = VALUES(shangpinbianhao),
  shangpinmingcheng = VALUES(shangpinmingcheng),
  shangpinleixing = VALUES(shangpinleixing),
  tupian = VALUES(tupian),
  shangpinxiangqing = VALUES(shangpinxiangqing),
  clicktime = VALUES(clicktime),
  price = VALUES(price);

-- ------------------------------------------------------------
-- 3. 销售排行榜：使用真实商品信息和合理的月销量
-- ------------------------------------------------------------
INSERT INTO shangpinxiaoshoupaixingbang
  (id, addtime, shangpinbianhao, shangpinmingcheng, shangpinleixing,
   shangpintupian, yuexiaoshouliang)
VALUES
  (41, DATE_SUB(NOW(), INTERVAL 4 DAY), 'SP2026001', '日式照烧三文鱼便当', '美食餐饮', '/springboot707pd/upload/shangpinxinxi_tupian1.jpg', 328),
  (42, DATE_SUB(NOW(), INTERVAL 4 DAY), 'SP2026007', '智能降噪蓝牙耳机', '数码电子', '/springboot707pd/upload/product_07_earbuds.jpg', 286),
  (43, DATE_SUB(NOW(), INTERVAL 3 DAY), 'SP2026010', '纯棉亲肤四件套', '家居生活', '/springboot707pd/upload/product_10_bedding.jpg', 243),
  (44, DATE_SUB(NOW(), INTERVAL 3 DAY), 'SP2026012', '城市通勤休闲跑鞋', '运动户外', '/springboot707pd/upload/product_12_shoes.jpg', 219),
  (45, DATE_SUB(NOW(), INTERVAL 2 DAY), 'SP2026015', '补水修护面膜套装', '美妆个护', '/springboot707pd/upload/product_15_mask.jpg', 198),
  (46, DATE_SUB(NOW(), INTERVAL 2 DAY), 'SP2026005', '菱格链条通勤单肩包', '箱包配饰', '/springboot707pd/upload/shangpinxinxi_tupian5.jpg', 176),
  (47, DATE_SUB(NOW(), INTERVAL 1 DAY), 'SP2026008', '多功能破壁料理机', '智能家电', '/springboot707pd/upload/product_08_blender.jpg', 154),
  (48, DATE_SUB(NOW(), INTERVAL 1 DAY), 'SP2026016', '精品挂耳咖啡礼盒', '美食餐饮', '/springboot707pd/upload/product_16_coffee.jpg', 147),
  (49, NOW(), 'SP2026017', '三模无线机械键盘', '数码电子', '/springboot707pd/upload/product_17_keyboard.jpg', 132),
  (50, NOW(), 'SP2026006', '《所谓情商高》沟通指南', '图书阅读', '/springboot707pd/upload/shangpinxinxi_tupian6.jpg', 118)
ON DUPLICATE KEY UPDATE
  addtime = VALUES(addtime),
  shangpinbianhao = VALUES(shangpinbianhao),
  shangpinmingcheng = VALUES(shangpinmingcheng),
  shangpinleixing = VALUES(shangpinleixing),
  shangpintupian = VALUES(shangpintupian),
  yuexiaoshouliang = VALUES(yuexiaoshouliang);

-- ------------------------------------------------------------
-- 4. 购物资讯：替换“标题1、内容1”等模板占位文本
-- ------------------------------------------------------------
INSERT INTO news (id, addtime, title, introduction, picture, content) VALUES
  (91, DATE_SUB(NOW(), INTERVAL 5 DAY), '夏季清爽好物选购指南',
   '从穿搭、饮食到居家用品，整理适合夏季使用的实用好物。',
   '/springboot707pd/upload/news_picture1.jpg',
   '<p>炎热季节选购商品时，应优先考虑透气、轻量和易清洁。服饰可以关注面料成分，食品应查看储存方式，家居用品则要兼顾耐用性与清洁成本。</p><p>本期精选清爽穿搭、便捷食品和实用小家电，帮助用户更快找到适合自己的夏日商品。</p>'),

  (92, DATE_SUB(NOW(), INTERVAL 4 DAY), '如何挑选适合客厅的智能电视',
   '从屏幕尺寸、画质、系统体验和接口配置四个方面介绍电视选购方法。',
   '/springboot707pd/upload/news_picture2.jpg',
   '<p>电视尺寸需要结合观看距离选择，画质方面可以关注分辨率、色彩表现和刷新率。经常使用游戏机或音响的用户，还应检查接口数量与规格。</p><p>智能系统是否流畅、投屏是否方便，同样会影响日常使用体验。</p>'),

  (93, DATE_SUB(NOW(), INTERVAL 3 DAY), '通勤穿搭中的配色与单品搭配',
   '用简洁的配色和实用单品提升日常通勤穿搭的完成度。',
   '/springboot707pd/upload/news_picture3.jpg',
   '<p>通勤穿搭可以从基础色入手，再用一件亮色上衣或配饰形成视觉重点。包袋和鞋履应兼顾容量、舒适度与整体风格。</p><p>保持颜色数量适中，可以让日常搭配更简洁耐看。</p>'),

  (94, DATE_SUB(NOW(), INTERVAL 2 DAY), '数码产品日常保养小技巧',
   '正确充电、清洁和收纳能够延长手机、耳机和键盘的使用寿命。',
   '/springboot707pd/upload/news_picture4.jpg',
   '<p>数码设备应避免长时间处于高温或潮湿环境，充电时尽量使用规格匹配的电源设备。屏幕和耳机可以使用柔软干布定期清洁。</p><p>不使用时妥善收纳，能够减少接口进灰和意外磕碰。</p>'),

  (95, DATE_SUB(NOW(), INTERVAL 1 DAY), '打造舒适卧室的三个关键细节',
   '从床品、照明和收纳入手，改善卧室的舒适度与实用性。',
   '/springboot707pd/upload/news_picture5.jpg',
   '<p>亲肤透气的床品能够改善睡眠体验，柔和且可调节的灯光适合睡前阅读。合理的床边收纳则可以减少杂乱，让空间更容易保持整洁。</p><p>选择卧室用品时，舒适和易维护比复杂装饰更重要。</p>'),

  (96, NOW(), '新手居家运动装备清单',
   '无需复杂器械，一张瑜伽垫和一双合适的运动鞋即可开始训练。',
   '/springboot707pd/upload/news_picture6.jpg',
   '<p>居家运动可以从拉伸、核心训练和低强度有氧开始。瑜伽垫需要具备防滑与缓冲能力，运动鞋则应选择合脚、支撑稳定的款式。</p><p>循序渐进并保持规律，比一次进行高强度训练更重要。</p>')
ON DUPLICATE KEY UPDATE
  addtime = VALUES(addtime),
  title = VALUES(title),
  introduction = VALUES(introduction),
  picture = VALUES(picture),
  content = VALUES(content);

-- ------------------------------------------------------------
-- 5. 商品评论：纠正原来无效的 refid=1-6，并补充真实评价
-- ------------------------------------------------------------
INSERT INTO discussshangpinxinxi
  (id, addtime, refid, userid, nickname, content, reply)
VALUES
  (101, DATE_SUB(NOW(), INTERVAL 4 DAY), 31, 11, '林小夏', '便当分量合适，三文鱼和配菜搭配不错，加热以后口感也可以。', '感谢您的评价，我们会继续优化菜品搭配。'),
  (102, DATE_SUB(NOW(), INTERVAL 3 DAY), 32, 12, '周先生', '电视画面清晰，投屏连接比较快，放在客厅尺寸正合适。', '感谢支持，建议定期更新系统以获得更好的使用体验。'),
  (103, DATE_SUB(NOW(), INTERVAL 2 DAY), 33, 13, '安然', '面料轻薄，夏天穿比较透气，版型和商品图片基本一致。', '感谢您的反馈，清洗时建议使用轻柔模式。'),
  (104, DATE_SUB(NOW(), INTERVAL 1 DAY), 34, 14, '数码爱好者', '系统运行流畅，拍照效果不错，日常使用续航能够满足需求。', '感谢您的认可，祝您使用愉快。'),
  (105, DATE_SUB(NOW(), INTERVAL 1 DAY), 35, 15, '叶子', '包的容量比预想中实用，通勤需要的小物品都能放进去。', '感谢您的评价，建议避免长时间接触水和尖锐物品。'),
  (106, NOW(), 36, 16, '读书笔记', '内容比较容易理解，案例贴近日常，适合快速阅读。', '感谢您的分享，希望本书能对您的沟通表达有所帮助。')
ON DUPLICATE KEY UPDATE
  addtime = VALUES(addtime),
  refid = VALUES(refid),
  nickname = VALUES(nickname),
  content = VALUES(content),
  reply = VALUES(reply);

-- ------------------------------------------------------------
-- 6. 用户：删除 2021 年模板用户，添加最近注册的演示用户
-- 所有演示账号密码均为 123456；身份证字段使用非真实的演示编号。
-- 同时清除旧登录令牌、失效收藏和旧地址，执行后使用新账号重新登录即可。
-- ------------------------------------------------------------
DELETE FROM token WHERE tablename = 'yonghu';
DELETE FROM storeup;
DELETE FROM cart;
DELETE FROM address;
DELETE FROM yonghu;

INSERT INTO yonghu
  (id, addtime, zhanghao, mima, xingming, xingbie, shouji,
   shenfenzheng, zhaopian, money)
VALUES
  (11, DATE_SUB(NOW(), INTERVAL 7 DAY), 'linxiaxia', '123456', '林晓夏', '女', '13800001011',
   'DEMO-ID-202601', '/springboot707pd/upload/yonghu_zhaopian1.jpg', 568.80),
  (12, DATE_SUB(NOW(), INTERVAL 6 DAY), 'zhouming', '123456', '周明远', '男', '13800001012',
   'DEMO-ID-202602', '/springboot707pd/upload/yonghu_zhaopian2.jpg', 1280.00),
  (13, DATE_SUB(NOW(), INTERVAL 5 DAY), 'anran', '123456', '许安然', '女', '13800001013',
   'DEMO-ID-202603', '/springboot707pd/upload/yonghu_zhaopian3.jpg', 356.50),
  (14, DATE_SUB(NOW(), INTERVAL 4 DAY), 'chenyu', '123456', '陈宇航', '男', '13800001014',
   'DEMO-ID-202604', '/springboot707pd/upload/yonghu_zhaopian4.jpg', 2088.00),
  (15, DATE_SUB(NOW(), INTERVAL 3 DAY), 'yeqing', '123456', '叶青青', '女', '13800001015',
   'DEMO-ID-202605', '/springboot707pd/upload/yonghu_zhaopian5.jpg', 899.90),
  (16, DATE_SUB(NOW(), INTERVAL 2 DAY), 'wangshuwen', '123456', '王书文', '男', '13800001016',
   'DEMO-ID-202606', '/springboot707pd/upload/yonghu_zhaopian6.jpg', 426.00);

INSERT INTO address (id, addtime, userid, address, name, phone, isdefault) VALUES
  (301, DATE_SUB(NOW(), INTERVAL 6 DAY), 11, '广东省广州市天河区体育西路88号', '林晓夏', '13800001011', '是'),
  (302, DATE_SUB(NOW(), INTERVAL 5 DAY), 12, '广东省深圳市南山区科技园路66号', '周明远', '13800001012', '是'),
  (303, DATE_SUB(NOW(), INTERVAL 4 DAY), 13, '广东省珠海市香洲区情侣中路28号', '许安然', '13800001013', '是'),
  (304, DATE_SUB(NOW(), INTERVAL 3 DAY), 14, '广东省佛山市禅城区季华五路18号', '陈宇航', '13800001014', '是'),
  (305, DATE_SUB(NOW(), INTERVAL 2 DAY), 15, '广东省东莞市南城区鸿福路99号', '叶青青', '13800001015', '是'),
  (306, DATE_SUB(NOW(), INTERVAL 1 DAY), 16, '广东省中山市东区中山五路32号', '王书文', '13800001016', '是');

-- ------------------------------------------------------------
-- 7. 订单：删除旧模板订单，生成最近 6 天的演示订单
-- 覆盖系统全部订单状态，商品名称、图片、单价和合计保持一致。
-- ------------------------------------------------------------
DELETE FROM orders;

INSERT INTO orders
  (id, addtime, orderid, tablename, userid, goodid, goodname, picture,
   buynumber, price, discountprice, total, discounttotal, type, status,
   address, tel, consignee)
VALUES
  (201, DATE_SUB(NOW(), INTERVAL 6 DAY), '202607100001', 'shangpinxinxi', 11, 31,
   '日式照烧三文鱼便当', '/springboot707pd/upload/shangpinxinxi_tupian1.jpg',
   2, 36.80, 36.80, 73.60, 73.60, 1, '已完成', '广东省广州市天河区体育西路88号', '13800001011', '林晓夏'),
  (202, DATE_SUB(NOW(), INTERVAL 5 DAY), '202607110001', 'shangpinxinxi', 12, 37,
   '智能降噪蓝牙耳机', '/springboot707pd/upload/product_07_earbuds.jpg',
   1, 699.00, 699.00, 699.00, 699.00, 2, '已完成', '广东省深圳市南山区科技园路66号', '13800001012', '周明远'),
  (203, DATE_SUB(NOW(), INTERVAL 4 DAY), '202607120001', 'shangpinxinxi', 13, 40,
   '纯棉亲肤四件套', '/springboot707pd/upload/product_10_bedding.jpg',
   1, 329.00, 329.00, 329.00, 329.00, 1, '已发货', '广东省珠海市香洲区情侣中路28号', '13800001013', '许安然'),
  (204, DATE_SUB(NOW(), INTERVAL 3 DAY), '202607130001', 'shangpinxinxi', 14, 34,
   'Mate系列智能手机', '/springboot707pd/upload/shangpinxinxi_tupian4.jpg',
   1, 4299.00, 4299.00, 4299.00, 4299.00, 2, '已发货', '广东省佛山市禅城区季华五路18号', '13800001014', '陈宇航'),
  (205, DATE_SUB(NOW(), INTERVAL 2 DAY), '202607140001', 'shangpinxinxi', 15, 35,
   '菱格链条通勤单肩包', '/springboot707pd/upload/shangpinxinxi_tupian5.jpg',
   1, 399.00, 399.00, 399.00, 399.00, 1, '已支付', '广东省东莞市南城区鸿福路99号', '13800001015', '叶青青'),
  (206, DATE_SUB(NOW(), INTERVAL 1 DAY), '202607150001', 'shangpinxinxi', 16, 47,
   '三模无线机械键盘', '/springboot707pd/upload/product_17_keyboard.jpg',
   1, 359.00, 359.00, 359.00, 359.00, 3, '已支付', '广东省中山市东区中山五路32号', '13800001016', '王书文'),
  (207, DATE_SUB(NOW(), INTERVAL 1 DAY), '202607150002', 'shangpinxinxi', 11, 39,
   '北欧陶瓷早餐杯', '/springboot707pd/upload/product_09_mug.jpg',
   2, 69.00, 69.00, 138.00, 138.00, 1, '未支付', '广东省广州市天河区体育西路88号', '13800001011', '林晓夏'),
  (208, NOW(), '202607160001', 'shangpinxinxi', 12, 38,
   '多功能破壁料理机', '/springboot707pd/upload/product_08_blender.jpg',
   1, 499.00, 499.00, 499.00, 499.00, 2, '未支付', '广东省深圳市南山区科技园路66号', '13800001012', '周明远'),
  (209, DATE_SUB(NOW(), INTERVAL 2 DAY), '202607140002', 'shangpinxinxi', 13, 43,
   '防滑加厚瑜伽垫套装', '/springboot707pd/upload/product_13_yoga_mat.jpg',
   1, 159.00, 159.00, 159.00, 159.00, 1, '已取消', '广东省珠海市香洲区情侣中路28号', '13800001013', '许安然'),
  (210, DATE_SUB(NOW(), INTERVAL 1 DAY), '202607150003', 'shangpinxinxi', 14, 48,
   '复古护眼阅读台灯', '/springboot707pd/upload/product_18_desk_lamp.jpg',
   1, 199.00, 199.00, 199.00, 199.00, 1, '已取消', '广东省佛山市禅城区季华五路18号', '13800001014', '陈宇航'),
  (211, DATE_SUB(NOW(), INTERVAL 4 DAY), '202607120002', 'shangpinxinxi', 15, 45,
   '补水修护面膜套装', '/springboot707pd/upload/product_15_mask.jpg',
   2, 119.00, 119.00, 238.00, 238.00, 2, '已退款', '广东省东莞市南城区鸿福路99号', '13800001015', '叶青青'),
  (212, DATE_SUB(NOW(), INTERVAL 3 DAY), '202607130002', 'shangpinxinxi', 16, 42,
   '城市通勤休闲跑鞋', '/springboot707pd/upload/product_12_shoes.jpg',
   1, 399.00, 399.00, 399.00, 399.00, 3, '已退款', '广东省中山市东区中山五路32号', '13800001016', '王书文');

-- ------------------------------------------------------------
-- 8. 同步收藏、购物车和订单中冗余保存的商品名称
-- 不修改订单价格和订单总额。
-- ------------------------------------------------------------
UPDATE orders o
JOIN shangpinxinxi p ON o.goodid = p.id AND o.tablename = 'shangpinxinxi'
SET o.goodname = p.shangpinmingcheng,
    o.picture = p.tupian;

UPDATE storeup s
JOIN shangpinxinxi p ON s.refid = p.id AND s.tablename = 'shangpinxinxi'
SET s.name = p.shangpinmingcheng;

UPDATE cart c
JOIN shangpinxinxi p ON c.goodid = p.id AND c.tablename = 'shangpinxinxi'
SET c.goodname = p.shangpinmingcheng,
    c.picture = p.tupian,
    c.price = p.price;

COMMIT;

-- ------------------------------------------------------------
-- 9. 执行后检查
-- ------------------------------------------------------------
SELECT COUNT(*) AS product_count FROM shangpinxinxi;
SELECT COUNT(*) AS category_count FROM shangpinleixing;
SELECT COUNT(*) AS news_count FROM news;
SELECT COUNT(*) AS user_count FROM yonghu;
SELECT COUNT(*) AS order_count FROM orders;

SELECT id, shangpinbianhao, shangpinmingcheng, shangpinleixing, price, tupian
FROM shangpinxinxi
ORDER BY id;

SELECT id, title, introduction
FROM news
ORDER BY id;

SELECT id, zhanghao, xingming, xingbie, shouji, money, addtime
FROM yonghu
ORDER BY id;

SELECT id, orderid, userid, goodname, buynumber, total, status, addtime
FROM orders
ORDER BY addtime DESC, id DESC;
