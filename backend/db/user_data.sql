-- 与 README 对齐：admin/123456、fank/123456；并补业主端、维修工端菜单
UPDATE t_user SET password = 'bfc62b3f67a4c3e57df84dad8cc48a3b' WHERE username = 'admin';

INSERT INTO t_role (ROLE_ID, role_name, remark, create_time, modify_time) VALUES
(2, '业主', '业主小程序/网页端', NOW(), NOW()),
(3, '维修工', '维修工端', NOW(), NOW());

-- 业主 fank / 123456
INSERT INTO t_user (USER_ID, username, password, dept_id, email, mobile, status, create_time, modify_time, ssex, description, avatar)
VALUES (2, 'fank', '5cfdfa876f1908a8432c752c67b3c748', 1, 'fank@qq.com', '13900000000', '1', NOW(), NOW(), '男', '业主账号', '');
INSERT INTO t_user_role (user_id, role_id) VALUES (2, 2);

-- 个性化配置，缺这条登录会因 config=null 报错
INSERT INTO t_user_config (USER_ID, theme, layout, multi_page, fix_siderbar, fix_header, color)
VALUES (2, 'light', 'side', '1', '1', '1', 'rgb(24, 144, 255)');

-- 业主端菜单
INSERT INTO t_menu (MENU_ID, parent_id, menu_name, path, component, perms, icon, type, order_num, create_time, modify_time) VALUES
(22, 0,  '我的服务', '/u',          'MenuView',                  NULL, 'appstore',   0, 1, NOW(), NOW()),
(23, 22, '我的房屋', '/u/houses',   'user/houses/Houses',        NULL, 'home',       0, 1, NOW(), NOW()),
(24, 22, '我要报修', '/u/repair',   'user/repair/Repair',        NULL, 'tool',       0, 2, NOW(), NOW()),
(25, 22, '申请记录', '/u/request',  'user/request/Request',      NULL, 'file',       0, 3, NOW(), NOW()),
(26, 22, '费用支付', '/u/pay',      'user/pay/Pay',              NULL, 'pay-circle', 0, 4, NOW(), NOW()),
(27, 22, '我的评价', '/u/evaluate', 'user/evaluate/Evaluate',    NULL, 'star',       0, 5, NOW(), NOW()),
(28, 22, '投诉建议', '/u/complaint','user/complaint/Complaint',  NULL, 'message',    0, 6, NOW(), NOW()),
(29, 22, '个人中心', '/u/personal', 'user/personal/Personal',    NULL, 'user',       0, 7, NOW(), NOW());

-- 维修工端菜单
INSERT INTO t_menu (MENU_ID, parent_id, menu_name, path, component, perms, icon, type, order_num, create_time, modify_time) VALUES
(30, 0,  '维修工作台', '/s',            'MenuView',                   NULL, 'tool',      0, 1, NOW(), NOW()),
(31, 30, '我的工单', '/s/repair',       'staff/repair/Repair',        NULL, 'file-done', 0, 1, NOW(), NOW()),
(32, 30, '设施巡检', '/s/inspection',   'staff/inspection/Inspection',NULL, 'safety',    0, 2, NOW(), NOW()),
(33, 30, '工单评价', '/s/evaluate',     'staff/evaluate/Evaluate',    NULL, 'star',      0, 3, NOW(), NOW()),
(34, 30, '投诉记录', '/s/complaint',    'staff/complaint/Complaint',  NULL, 'message',   0, 4, NOW(), NOW()),
(35, 30, '个人中心', '/s/personal',     'staff/personal/Personal',    NULL, 'user',      0, 5, NOW(), NOW());

INSERT INTO t_role_menu (role_id, menu_id) SELECT 2, MENU_ID FROM t_menu WHERE MENU_ID BETWEEN 22 AND 29;
INSERT INTO t_role_menu (role_id, menu_id) SELECT 3, MENU_ID FROM t_menu WHERE MENU_ID BETWEEN 30 AND 35;
