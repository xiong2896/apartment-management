-- 公寓报修系统 菜单数据（按 frontend/src/views 实际页面生成）
DELETE FROM t_role_menu;
DELETE FROM t_menu;

INSERT INTO t_menu (MENU_ID, parent_id, menu_name, path, component, perms, icon, type, order_num, create_time, modify_time) VALUES
(1,  0,  '物业管理', '/manage',            'MenuView',                     NULL, 'appstore',      0, 1, NOW(), NOW()),
(2,  1,  '楼宇管理', '/manage/building',   'manage/building/Building',     NULL, 'bank',          0, 1, NOW(), NOW()),
(3,  1,  '房屋管理', '/manage/houses',     'manage/houses/Houses',         NULL, 'home',          0, 2, NOW(), NOW()),
(4,  1,  '业主管理', '/manage/owner',      'manage/owner/Owner',           NULL, 'team',          0, 3, NOW(), NOW()),
(5,  1,  '设备管理', '/manage/device',     'manage/device/Device',         NULL, 'tool',          0, 4, NOW(), NOW()),
(6,  1,  '物品管理', '/manage/goods',      'manage/goods/Goods',           NULL, 'shopping',      0, 5, NOW(), NOW()),
(7,  1,  '采购申请', '/manage/rurchase',   'manage/rurchase/Rurchase',     NULL, 'shopping-cart', 0, 6, NOW(), NOW()),
(8,  1,  '安全巡检', '/manage/inspection', 'manage/inspection/Inspection', NULL, 'safety',        0, 7, NOW(), NOW()),

(9,  0,  '报修管理', '/repair',            'MenuView',                     NULL, 'tool',          0, 2, NOW(), NOW()),
(10, 9,  '报修工单', '/repair/order',      'manage/repair/Repair',         NULL, 'file-done',     0, 1, NOW(), NOW()),
(11, 9,  '房屋报修', '/repair/houses',     'manage/houses-repair/Repair',  NULL, 'file',          0, 2, NOW(), NOW()),
(12, 9,  '投诉建议', '/repair/complaint',  'manage/complaint/Complaint',   NULL, 'message',       0, 3, NOW(), NOW()),
(13, 9,  '评价管理', '/repair/evaluate',   'manage/evaluate/Evaluate',     NULL, 'star',          0, 4, NOW(), NOW()),

(14, 0,  '信息公告', '/bulletin',          'MenuView',                     NULL, 'notification',  0, 3, NOW(), NOW()),
(15, 14, '公告管理', '/bulletin/list',     'manage/bulletin/Bulletin',     NULL, 'sound',         0, 1, NOW(), NOW()),

(16, 0,  '系统管理', '/system',            'MenuView',                     NULL, 'setting',       0, 4, NOW(), NOW()),
(17, 16, '用户管理', '/system/user',       'system/user/User',             NULL, 'user',          0, 1, NOW(), NOW()),
(18, 16, '角色管理', '/system/role',       'system/role/Role',             NULL, 'idcard',        0, 2, NOW(), NOW()),
(19, 16, '菜单管理', '/system/menu',       'system/menu/Menu',             NULL, 'menu',          0, 3, NOW(), NOW()),
(20, 16, '部门管理', '/system/dept',       'system/dept/Dept',             NULL, 'cluster',       0, 4, NOW(), NOW()),
(21, 16, '字典管理', '/system/dict',       'system/dict/Dict',             NULL, 'book',          0, 5, NOW(), NOW());

INSERT INTO t_role_menu (role_id, menu_id)
SELECT 1, MENU_ID FROM t_menu;
