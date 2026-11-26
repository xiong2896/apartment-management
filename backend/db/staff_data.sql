-- 员工账号（密码统一 123456）
-- 维修工：zhangsan / lisi      物业员工：staff

INSERT INTO t_dept (DEPT_ID,parent_id,dept_name,order_num,create_time,modify_time) VALUES
(2,1,'维修班组',2,NOW(),NOW()),
(3,1,'客服中心',3,NOW(),NOW());

INSERT INTO t_role (ROLE_ID,role_name,remark,create_time,modify_time) VALUES
(4,'物业员工','物业工作人员/客服，只能管业务，不碰系统设置',NOW(),NOW());

-- 维修工 1：张伟
INSERT INTO t_user (USER_ID,username,password,dept_id,email,mobile,status,create_time,modify_time,ssex,description,avatar)
VALUES (4,'zhangsan','423ce0fe0939bd2e3a61b8faffe79ccc',2,'zhangwei@qq.com','13700000001','1',NOW(),NOW(),'男','维修工-电工','');
-- 维修工 2：李强
INSERT INTO t_user (USER_ID,username,password,dept_id,email,mobile,status,create_time,modify_time,ssex,description,avatar)
VALUES (5,'lisi','a86c34bda4aece41356eb2adbf6c8d33',2,'liqiang@qq.com','13700000002','1',NOW(),NOW(),'男','维修工-水暖','');
-- 物业员工：王芳
INSERT INTO t_user (USER_ID,username,password,dept_id,email,mobile,status,create_time,modify_time,ssex,description,avatar)
VALUES (6,'staff','8b410380cfb8b848a82aeda98ef60a34',3,'wangfang@qq.com','13600000001','1',NOW(),NOW(),'女','物业客服','');

INSERT INTO t_user_config (USER_ID,theme,layout,multi_page,fix_siderbar,fix_header,color) VALUES
(4,'light','side','1','1','1','rgb(24, 144, 255)'),
(5,'light','side','1','1','1','rgb(24, 144, 255)'),
(6,'light','side','1','1','1','rgb(24, 144, 255)');

INSERT INTO t_user_role (user_id,role_id) VALUES (4,3),(5,3),(6,4);

-- 维修工档案：把原来的“张师傅”改成张伟并绑定账号，再补一个李强
UPDATE worker_info SET name='张伟', phone='13700000001', user_id=4, type=1 WHERE id=1;
INSERT INTO worker_info (id,name,phone,image,type,create_date,user_id) VALUES
(2,'李强','13700000002','',2,NOW(),5);

-- 物业员工菜单：物业管理 + 报修管理 + 信息公告（不含系统管理）
DELETE FROM t_role_menu WHERE role_id = 4;
INSERT INTO t_role_menu (role_id,menu_id) SELECT 4, MENU_ID FROM t_menu WHERE MENU_ID BETWEEN 1 AND 15;
