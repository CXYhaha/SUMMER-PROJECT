-- 网上电商平台：更新首页三张轮播图
SET NAMES utf8mb4;
USE springboot707pd;

START TRANSACTION;

UPDATE config
SET value = '/springboot707pd/upload/banner_digital.png'
WHERE name = 'picture1';

UPDATE config
SET value = '/springboot707pd/upload/banner_fashion.png'
WHERE name = 'picture2';

UPDATE config
SET value = '/springboot707pd/upload/banner_appliance.png'
WHERE name = 'picture3';

COMMIT;

SELECT id, name, value
FROM config
WHERE name IN ('picture1', 'picture2', 'picture3')
ORDER BY id;
