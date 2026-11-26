# 数据库初始化说明

按顺序导入即可（MySQL 8.0，字符集 utf8mb4）。

## 1. 建库

```sql
CREATE DATABASE apartment_repair_cos DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
```

## 2. 导入（顺序不能乱）

| 顺序 | 文件 | 内容 |
|---|---|---|
| 1 | `schema.sql` | 29 张表结构（含 t_pay_record） |
| 2 | `menu_data.sql` | 管理端菜单（物业/报修/公告/系统管理）并授权给管理员 |
| 3 | `user_data.sql` | admin、fank 账号 + 业主/维修工角色与菜单 |
| 4 | `staff_data.sql` | 维修工 zhangsan/lisi、物业员工 staff，部门与维修工档案 |
| 5 | `demo_data.sql` | 演示业务数据（房屋、工单、申请、支付单等，可选） |

命令行示例（Windows 下注意加 `--default-character-set=utf8mb4`，否则中文会报 1366）：

```bash
mysql --default-character-set=utf8mb4 -uroot -p apartment_repair_cos < schema.sql
mysql --default-character-set=utf8mb4 -uroot -p apartment_repair_cos < menu_data.sql
mysql --default-character-set=utf8mb4 -uroot -p apartment_repair_cos < user_data.sql
mysql --default-character-set=utf8mb4 -uroot -p apartment_repair_cos < staff_data.sql
mysql --default-character-set=utf8mb4 -uroot -p apartment_repair_cos < demo_data.sql
```

## 3. 账号（密码统一 123456）

| 账号 | 角色 | 说明 |
|---|---|---|
| admin | 管理员 | 全部模块 |
| staff | 物业员工 | 物业/报修/公告，无系统管理 |
| zhangsan | 维修工 | 张伟，看派给自己的工单 |
| lisi | 维修工 | 李强 |
| fank | 业主 | 报修、申请、支付、评价、投诉 |

## 4. 注意

- 新建用户必须同时往 `t_user_config` 插一条，否则登录返回 `config: null`，前端会白屏卡住。
- `repair_info.user_id`、`goods_request.user_id` 存的是 **owner_info.id**，不是系统用户 id；SQL 里用 `oi.id = ri.user_id` 关联，再用 `oi.user_id = 系统用户id` 过滤。
- 上传目录由 `application.yml` 的 `file.upload-path` 决定（默认 `D:/apartment_repair_cos/upload`），换成自己的路径记得同步建目录。
