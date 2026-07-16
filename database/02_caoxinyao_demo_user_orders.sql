-- ============================================================
-- 答辩演示用户与订单数据
-- 数据库：springboot707pd
-- 登录账号：caoxinyao
-- 登录密码：123456
-- 姓名：曹鑫尧
--
-- 说明：
-- 1. 可重复执行。
-- 2. 只替换 caoxinyao（固定用户 ID=17）的演示数据。
-- 3. 不影响其他用户、商品和订单。
-- 4. 共生成 18 条订单，六种订单状态各 3 条。
-- ============================================================

SET NAMES utf8mb4;
USE springboot707pd;

START TRANSACTION;

-- 清理这个演示账号以前的数据，避免重复执行产生重复记录。
DELETE FROM token
WHERE tablename = 'yonghu'
  AND (userid = 17 OR username = 'caoxinyao');

DELETE FROM cart
WHERE userid = 17;

DELETE FROM storeup
WHERE userid = 17;

DELETE FROM address
WHERE userid = 17;

DELETE FROM orders
WHERE userid = 17
   OR orderid LIKE 'CXY202607%';

DELETE FROM yonghu
WHERE id = 17
   OR zhanghao = 'caoxinyao';

-- ------------------------------------------------------------
-- 1. 演示用户
-- ------------------------------------------------------------
INSERT INTO yonghu
  (id, addtime, zhanghao, mima, xingming, xingbie, shouji,
   shenfenzheng, zhaopian, money)
VALUES
  (17, DATE_SUB(NOW(), INTERVAL 10 DAY),
   'caoxinyao', '123456', '曹鑫尧', '男', '13800001017',
   'DEMO-ID-CAO-XINYAO',
   '/springboot707pd/upload/yonghu_zhaopian4.jpg',
   8888.00);

-- 默认收货地址
INSERT INTO address
  (id, addtime, userid, address, name, phone, isdefault)
VALUES
  (307, DATE_SUB(NOW(), INTERVAL 9 DAY), 17,
   '山东省威海市文化西路180号',
   '曹鑫尧', '13800001017', '是');

-- ------------------------------------------------------------
-- 2. 演示订单
-- 状态分布：
-- 已完成、已发货、已支付、未支付、已取消、已退款，各 3 条。
-- 日期使用相对时间，执行当天会自动成为最新日期。
-- ------------------------------------------------------------
INSERT INTO orders
  (id, addtime, orderid, tablename, userid, goodid, goodname, picture,
   buynumber, price, discountprice, total, discounttotal, type, status,
   address, tel, consignee)
VALUES
  -- 已完成：较早订单
  (301, DATE_SUB(NOW(), INTERVAL 9 DAY), 'CXY20260707001',
   'shangpinxinxi', 17, 31, '日式照烧三文鱼便当',
   '/springboot707pd/upload/shangpinxinxi_tupian1.jpg',
   2, 36.80, 36.80, 73.60, 73.60, 1, '已完成',
   '山东省威海市文化西路180号',
   '13800001017', '曹鑫尧'),

  (302, DATE_SUB(NOW(), INTERVAL 8 DAY), 'CXY20260708001',
   'shangpinxinxi', 17, 37, '智能降噪蓝牙耳机',
   '/springboot707pd/upload/product_07_earbuds.jpg',
   1, 699.00, 659.00, 699.00, 659.00, 2, '已完成',
   '山东省威海市文化西路180号',
   '13800001017', '曹鑫尧'),

  (303, DATE_SUB(NOW(), INTERVAL 7 DAY), 'CXY20260709001',
   'shangpinxinxi', 17, 36, '《所谓情商高》沟通指南',
   '/springboot707pd/upload/shangpinxinxi_tupian6.jpg',
   2, 49.80, 45.80, 99.60, 91.60, 1, '已完成',
   '山东省威海市文化西路180号',
   '13800001017', '曹鑫尧'),

  -- 已发货
  (304, DATE_SUB(NOW(), INTERVAL 6 DAY), 'CXY20260710001',
   'shangpinxinxi', 17, 40, '纯棉亲肤四件套',
   '/springboot707pd/upload/product_10_bedding.jpg',
   1, 329.00, 329.00, 329.00, 329.00, 2, '已发货',
   '山东省威海市文化西路180号',
   '13800001017', '曹鑫尧'),

  (305, DATE_SUB(NOW(), INTERVAL 5 DAY), 'CXY20260711001',
   'shangpinxinxi', 17, 41, '轻量防泼水双肩包',
   '/springboot707pd/upload/product_11_backpack.jpg',
   1, 259.00, 239.00, 259.00, 239.00, 1, '已发货',
   '山东省威海市文化西路180号',
   '13800001017', '曹鑫尧'),

  (306, DATE_SUB(NOW(), INTERVAL 4 DAY), 'CXY20260712001',
   'shangpinxinxi', 17, 47, '三模无线机械键盘',
   '/springboot707pd/upload/product_17_keyboard.jpg',
   1, 359.00, 339.00, 359.00, 339.00, 3, '已发货',
   '山东省威海市文化西路180号',
   '13800001017', '曹鑫尧'),

  -- 已支付：等待商家发货
  (307, DATE_SUB(NOW(), INTERVAL 3 DAY), 'CXY20260713001',
   'shangpinxinxi', 17, 32, '4K超薄全面屏电视',
   '/springboot707pd/upload/shangpinxinxi_tupian2.jpg',
   1, 3299.00, 3199.00, 3299.00, 3199.00, 2, '已支付',
   '山东省威海市文化西路180号',
   '13800001017', '曹鑫尧'),

  (308, DATE_SUB(NOW(), INTERVAL 2 DAY), 'CXY20260714001',
   'shangpinxinxi', 17, 38, '多功能破壁料理机',
   '/springboot707pd/upload/product_08_blender.jpg',
   1, 499.00, 469.00, 499.00, 469.00, 1, '已支付',
   '山东省威海市文化西路180号',
   '13800001017', '曹鑫尧'),

  (309, DATE_SUB(NOW(), INTERVAL 1 DAY), 'CXY20260715001',
   'shangpinxinxi', 17, 42, '城市通勤休闲跑鞋',
   '/springboot707pd/upload/product_12_shoes.jpg',
   1, 399.00, 379.00, 399.00, 379.00, 3, '已支付',
   '山东省威海市文化西路180号',
   '13800001017', '曹鑫尧'),

  -- 未支付：最新的待付款订单
  (310, DATE_SUB(NOW(), INTERVAL 1 DAY), 'CXY20260715002',
   'shangpinxinxi', 17, 34, 'Mate系列智能手机',
   '/springboot707pd/upload/shangpinxinxi_tupian4.jpg',
   1, 4299.00, 4199.00, 4299.00, 4199.00, 2, '未支付',
   '山东省威海市文化西路180号',
   '13800001017', '曹鑫尧'),

  (311, NOW(), 'CXY20260716001',
   'shangpinxinxi', 17, 39, '北欧陶瓷早餐杯',
   '/springboot707pd/upload/product_09_mug.jpg',
   2, 69.00, 69.00, 138.00, 138.00, 1, '未支付',
   '山东省威海市文化西路180号',
   '13800001017', '曹鑫尧'),

  (312, NOW(), 'CXY20260716002',
   'shangpinxinxi', 17, 48, '复古护眼阅读台灯',
   '/springboot707pd/upload/product_18_desk_lamp.jpg',
   1, 199.00, 189.00, 199.00, 189.00, 3, '未支付',
   '山东省威海市文化西路180号',
   '13800001017', '曹鑫尧'),

  -- 已取消
  (313, DATE_SUB(NOW(), INTERVAL 5 DAY), 'CXY20260711002',
   'shangpinxinxi', 17, 33, '法式轻盈无袖雪纺衫',
   '/springboot707pd/upload/shangpinxinxi_tupian3.jpg',
   1, 129.00, 129.00, 129.00, 129.00, 1, '已取消',
   '山东省威海市文化西路180号',
   '13800001017', '曹鑫尧'),

  (314, DATE_SUB(NOW(), INTERVAL 3 DAY), 'CXY20260713002',
   'shangpinxinxi', 17, 43, '防滑加厚瑜伽垫套装',
   '/springboot707pd/upload/product_13_yoga_mat.jpg',
   1, 159.00, 159.00, 159.00, 159.00, 2, '已取消',
   '山东省威海市文化西路180号',
   '13800001017', '曹鑫尧'),

  (315, DATE_SUB(NOW(), INTERVAL 2 DAY), 'CXY20260714002',
   'shangpinxinxi', 17, 44, '氨基酸温和洁面乳',
   '/springboot707pd/upload/product_14_cleanser.jpg',
   2, 89.00, 89.00, 178.00, 178.00, 1, '已取消',
   '山东省威海市文化西路180号',
   '13800001017', '曹鑫尧'),

  -- 已退款
  (316, DATE_SUB(NOW(), INTERVAL 7 DAY), 'CXY20260709002',
   'shangpinxinxi', 17, 35, '菱格链条通勤单肩包',
   '/springboot707pd/upload/shangpinxinxi_tupian5.jpg',
   1, 399.00, 379.00, 399.00, 379.00, 2, '已退款',
   '山东省威海市文化西路180号',
   '13800001017', '曹鑫尧'),

  (317, DATE_SUB(NOW(), INTERVAL 6 DAY), 'CXY20260710002',
   'shangpinxinxi', 17, 45, '补水修护面膜套装',
   '/springboot707pd/upload/product_15_mask.jpg',
   2, 119.00, 109.00, 238.00, 218.00, 1, '已退款',
   '山东省威海市文化西路180号',
   '13800001017', '曹鑫尧'),

  (318, DATE_SUB(NOW(), INTERVAL 4 DAY), 'CXY20260712002',
   'shangpinxinxi', 17, 46, '精品挂耳咖啡礼盒',
   '/springboot707pd/upload/product_16_coffee.jpg',
   3, 99.00, 89.00, 297.00, 267.00, 3, '已退款',
   '山东省威海市文化西路180号',
   '13800001017', '曹鑫尧');

COMMIT;

-- ------------------------------------------------------------
-- 执行后检查
-- ------------------------------------------------------------
SELECT id, zhanghao, xingming, xingbie, shouji, money, addtime
FROM yonghu
WHERE zhanghao = 'caoxinyao';

SELECT status, COUNT(*) AS order_count
FROM orders
WHERE userid = 17
GROUP BY status
ORDER BY status;

SELECT id, orderid, goodname, buynumber, total, discounttotal, status, addtime
FROM orders
WHERE userid = 17
ORDER BY addtime DESC, id DESC;
