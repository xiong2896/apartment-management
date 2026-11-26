package cc.mrbird.febs.cos.controller;


import cc.mrbird.febs.common.utils.CurrentUserUtil;
import cc.mrbird.febs.common.utils.R;
import cc.mrbird.febs.cos.entity.*;
import cc.mrbird.febs.cos.service.IGoodsBelongService;
import cc.mrbird.febs.cos.service.IGoodsRequestService;
import cc.mrbird.febs.cos.service.IOwnerInfoService;
import cc.mrbird.febs.cos.service.IRepairInfoService;
import cc.mrbird.febs.cos.service.IRepairLogService;
import cc.mrbird.febs.cos.service.IWorkerInfoService;
import cc.mrbird.febs.system.domain.User;
import cn.hutool.core.date.DateUtil;
import cn.hutool.core.util.NumberUtil;
import cn.hutool.core.util.StrUtil;
import cn.hutool.json.JSONArray;
import cn.hutool.json.JSONUtil;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;

import java.math.BigDecimal;
import java.util.Date;
import java.util.List;

/**
 * @author FanK
 */
@RestController
@RequestMapping("/cos/repair-info")
@RequiredArgsConstructor(onConstructor_ = @Autowired)
public class RepairInfoController {

    private final IRepairInfoService repairInfoService;

    private final IOwnerInfoService ownerInfoService;

    private final IGoodsRequestService goodsRequestService;

    private final IGoodsBelongService goodsBelongService;

    private final IRepairLogService repairLogService;

    private final IWorkerInfoService workerInfoService;

    /** 工单状态：0 待派单 / 1 已派单（待接单）/ 2 已完成 / 3 维修中 / 4 已取消 */
    private static final int S_PENDING = 0;
    private static final int S_DISPATCHED = 1;
    private static final int S_DONE = 2;
    private static final int S_REPAIRING = 3;
    private static final int S_CANCELED = 4;

    /**
     * 各状态工单数量统计（按角色隔离：业主看自己、维修工看派给自己的、其余看全部）
     */
    @GetMapping("/count")
    public R count() {
        User current = CurrentUserUtil.getCurrentUser();
        com.baomidou.mybatisplus.core.conditions.query.QueryWrapper<RepairInfo> wrapper =
                Wrappers.<RepairInfo>query().select("repair_status AS status", "count(*) AS num").groupBy("repair_status");
        if (current != null) {
            if (CurrentUserUtil.isOwner(current)) {
                OwnerInfo ownerInfo = ownerInfoService.getOne(Wrappers.<OwnerInfo>lambdaQuery()
                        .eq(OwnerInfo::getUserId, current.getUserId().intValue()), false);
                if (ownerInfo != null) {
                    wrapper.eq("user_id", ownerInfo.getId());
                }
            } else if (CurrentUserUtil.isWorker(current)) {
                WorkerInfo workerInfo = workerInfoService.getOne(Wrappers.<WorkerInfo>lambdaQuery()
                        .eq(WorkerInfo::getUserId, current.getUserId().intValue()), false);
                if (workerInfo != null) {
                    wrapper.eq("worker", workerInfo.getId());
                }
            }
        }
        return R.ok(repairInfoService.listMaps(wrapper));
    }

    /**
     * 查看维修详情
     *
     * @param repairId
     * @return
     */
    @GetMapping("/repairInfoById")
    public R repairInfoById(Integer repairId) {
        return R.ok(repairInfoService.repairInfoById(repairId));
    }

    /**
     * 添加维修信息
     *
     * @param repairInfo 维修信息
     * @return 结果
     */
    @PostMapping("/repairRequest")
    @Transactional(rollbackFor = Exception.class)
    public R repairRequest(RepairInfo repairInfo) {

        GoodsRequest goodsRequest = new GoodsRequest();
        goodsRequest.setNum("REQ-" + System.currentTimeMillis());
        goodsRequest.setStep(0);
        goodsRequest.setCreateDate(DateUtil.formatDateTime(new Date()));
        goodsRequest.setUserId(repairInfo.getUserId());
        goodsRequest.setContent(repairInfo.getContent());

        JSONArray array = JSONUtil.parseArray(repairInfo.getGoodsList());
        List<GoodsBelong> goodsBelongList = JSONUtil.toList(array, GoodsBelong.class);
        // 计算总价格
        BigDecimal totalAmount = BigDecimal.ZERO;
        for (GoodsBelong goodsBelong : goodsBelongList) {
            totalAmount = NumberUtil.add(totalAmount, NumberUtil.mul(goodsBelong.getPrice(), goodsBelong.getAmount()));
        }
        goodsBelongList.forEach(item -> {
            // 添加所属信息
            GoodsBelong goodsBelong = new GoodsBelong();
            goodsBelong.setNum(goodsRequest.getNum());
            goodsBelong.setCreateDate(DateUtil.formatDateTime(new Date()));
            goodsBelong.setAmount(item.getAmount());
            goodsBelong.setName(item.getName());
            goodsBelong.setPrice(item.getPrice());
            goodsBelong.setType(item.getType());
            goodsBelong.setTypeId(item.getTypeId());
            goodsBelong.setUnit(item.getUnit());
            goodsBelongService.save(goodsBelong);
        });

        // 更新维修订单申请单号
        repairInfoService.update(Wrappers.<RepairInfo>lambdaUpdate().set(RepairInfo::getRequestNo, goodsRequest.getNum())
                .set(RepairInfo::getTotalPrice, totalAmount)
                .set(RepairInfo::getDeviceId, repairInfo.getDeviceId())
                .eq(RepairInfo::getId, repairInfo.getId()));

        return R.ok(goodsRequestService.save(goodsRequest));
    }

    /**
     * 分页查询房屋维修统计
     *
     * @param page       分页对象
     * @param repairInfo 房屋
     * @return 结果
     */
    @GetMapping("/repair/page")
    public R selectHouseRepairPage(Page<HousesInfo> page, RepairInfo repairInfo) {
        return R.ok(repairInfoService.selectHouseRepairPage(page, repairInfo));
    }

    /**
     * 查询主页信息
     *
     * @return 结果
     */
    @GetMapping("/home/data")
    public R homeData() {
        return R.ok(repairInfoService.homeData());
    }

    /**
     * 数据统计
     *
     * @param checkDate 选择日期
     * @return 结果
     */
    @GetMapping("/statistics")
    public R selectRoomStatistics(@RequestParam(value = "checkDate", required = false) String checkDate) {
        return R.ok(repairInfoService.selectStatistics(checkDate));
    }

    /**
     * 修改维修状态
     *
     * @param repairId
     * @return
     */
    @GetMapping("/down")
    public R down(Integer repairId) {
        return R.ok(repairInfoService.update(Wrappers.<RepairInfo>lambdaUpdate().set(RepairInfo::getRepairStatus, 2).set(RepairInfo::getRepairDate, DateUtil.formatDateTime(new Date())).eq(RepairInfo::getId, repairId)));
    }

    /**
     * 支付回调
     *
     * @param orderCode 订单编号
     * @return 结果
     */
    @GetMapping("/payment")
    public R payment(String orderCode) {
        return R.ok(repairInfoService.update(Wrappers.<RepairInfo>lambdaUpdate().set(RepairInfo::getPayDate, DateUtil.formatDateTime(new Date())).eq(RepairInfo::getCode, orderCode)));
    }

    /**
     * 分页查询维修信息
     *
     * @param page
     * @param repairInfo
     * @return
     */
    @GetMapping("/page")
    public R page(Page page, RepairInfo repairInfo) {
        // 按角色做数据隔离：业主只看自己的工单，维修工只看派给自己的
        cc.mrbird.febs.system.domain.User current = cc.mrbird.febs.common.utils.CurrentUserUtil.getCurrentUser();
        if (current != null) {
            Integer currentId = current.getUserId().intValue();
            if (cc.mrbird.febs.common.utils.CurrentUserUtil.isOwner(current)) {
                repairInfo.setUserId(currentId);
                repairInfo.setStaffId(null);
            } else if (cc.mrbird.febs.common.utils.CurrentUserUtil.isWorker(current)) {
                repairInfo.setStaffId(currentId);
                repairInfo.setUserId(null);
            }
        }
        return R.ok(repairInfoService.repairInfoByPage(page, repairInfo));
    }

    /**
     * 添加维修信息
     *
     * @param repairInfo
     * @return
     */
    @PostMapping
    public R save(RepairInfo repairInfo) {
        repairInfo.setCode("ORD-" + System.currentTimeMillis());
        repairInfo.setRepairStatus(0);
        repairInfo.setCreateDate(DateUtil.formatDateTime(new Date()));

        OwnerInfo ownerInfo = ownerInfoService.getOne(Wrappers.<OwnerInfo>lambdaQuery().eq(OwnerInfo::getUserId, repairInfo.getUserId()));
        if (ownerInfo == null) {
            return R.error("当前账号还没有绑定业主档案，无法报修");
        }
        repairInfo.setUserId(ownerInfo.getId());
        boolean ok = repairInfoService.save(repairInfo);
        if (ok) {
            writeLog(repairInfo, null, S_PENDING, "提交", "业主提交报修");
        }
        return R.ok(ok);
    }

    /**
     * 修改维修信息
     *
     * @param repairInfo
     * @return
     */
    @PutMapping
    public R edit(RepairInfo repairInfo) {
        RepairInfo old = repairInfoService.getById(repairInfo.getId());
        if (old == null) {
            return R.error("工单不存在");
        }
        int oldStatus = old.getRepairStatus() == null ? S_PENDING : old.getRepairStatus();
        Integer newStatus = repairInfo.getRepairStatus();
        if (newStatus == null) {
            // 前端没传状态：待派单的置为已派单，其余保持不变
            newStatus = oldStatus == S_PENDING ? S_DISPATCHED : oldStatus;
            repairInfo.setRepairStatus(newStatus);
        }
        if (oldStatus != newStatus) {
            String invalid = checkTransition(oldStatus, newStatus);
            if (invalid != null) {
                return R.error(invalid);
            }
        }
        if ((newStatus == S_REPAIRING || newStatus == S_DONE) && StrUtil.isBlank(repairInfo.getRepairDate())) {
            repairInfo.setRepairDate(DateUtil.formatDateTime(new Date()));
        }
        // 分析此房屋维修情况
        repairInfoService.repairAnalyze(old.getHousesId());
        boolean ok = repairInfoService.updateById(repairInfo);
        if (ok && oldStatus != newStatus) {
            writeLog(old, oldStatus, newStatus, actionOf(newStatus), null);
        }
        return R.ok(ok);
    }

    /**
     * 删除维修信息
     *
     * @param ids
     * @return
     */
    @DeleteMapping("/{ids}")
    public R deleteByIds(@PathVariable("ids") List<Integer> ids) {
        return R.ok(repairInfoService.removeByIds(ids));
    }

    /**
     * 派单：待派单 → 已派单
     */
    @Transactional(rollbackFor = Exception.class)
    @PostMapping("/dispatch")
    public R dispatch(Integer id, Integer worker) {
        RepairInfo old = repairInfoService.getById(id);
        if (old == null) {
            return R.error("工单不存在");
        }
        if (worker == null) {
            return R.error("请选择维修工");
        }
        WorkerInfo workerInfo = workerInfoService.getById(worker);
        if (workerInfo == null) {
            return R.error("维修工不存在");
        }
        int oldStatus = old.getRepairStatus() == null ? S_PENDING : old.getRepairStatus();
        String invalid = checkTransition(oldStatus, S_DISPATCHED);
        if (invalid != null) {
            return R.error(invalid);
        }
        repairInfoService.update(Wrappers.<RepairInfo>lambdaUpdate()
                .set(RepairInfo::getWorker, worker)
                .set(RepairInfo::getRepairStatus, S_DISPATCHED)
                .eq(RepairInfo::getId, id));
        writeLog(old, oldStatus, S_DISPATCHED, "派单", "派单给 " + workerInfo.getName());
        return R.ok(true);
    }

    /**
     * 接单：已派单 → 维修中（维修工）
     */
    @Transactional(rollbackFor = Exception.class)
    @PostMapping("/accept")
    public R accept(Integer id) {
        User current = CurrentUserUtil.getCurrentUser();
        if (current == null) {
            return R.error("登录已失效，请重新登录");
        }
        RepairInfo old = repairInfoService.getById(id);
        if (old == null) {
            return R.error("工单不存在");
        }
        WorkerInfo workerInfo = workerInfoService.getOne(Wrappers.<WorkerInfo>lambdaQuery()
                .eq(WorkerInfo::getUserId, current.getUserId().intValue()), false);
        if (workerInfo == null) {
            return R.error("当前账号还没有绑定维修工档案");
        }
        if (old.getWorker() == null || !old.getWorker().equals(workerInfo.getId())) {
            return R.error("该工单没有派给你，不能接单");
        }
        int oldStatus = old.getRepairStatus() == null ? S_PENDING : old.getRepairStatus();
        String invalid = checkTransition(oldStatus, S_REPAIRING);
        if (invalid != null) {
            return R.error(invalid);
        }
        repairInfoService.update(Wrappers.<RepairInfo>lambdaUpdate()
                .set(RepairInfo::getRepairStatus, S_REPAIRING)
                .set(RepairInfo::getRepairDate, DateUtil.formatDateTime(new Date()))
                .eq(RepairInfo::getId, id));
        writeLog(old, oldStatus, S_REPAIRING, "接单", "维修工接单，开始上门维修");
        return R.ok(true);
    }

    /**
     * 完工：维修中 / 已派单 → 已完成（需填维修费用）
     */
    @Transactional(rollbackFor = Exception.class)
    @PostMapping("/finish")
    public R finish(Integer id, BigDecimal totalPrice, String remark) {
        RepairInfo old = repairInfoService.getById(id);
        if (old == null) {
            return R.error("工单不存在");
        }
        int oldStatus = old.getRepairStatus() == null ? S_PENDING : old.getRepairStatus();
        String invalid = checkTransition(oldStatus, S_DONE);
        if (invalid != null) {
            return R.error(invalid);
        }
        if (totalPrice == null) {
            return R.error("请填写维修费用");
        }
        if (totalPrice.compareTo(BigDecimal.ZERO) < 0) {
            return R.error("维修费用不能小于 0");
        }
        String now = DateUtil.formatDateTime(new Date());
        repairInfoService.update(Wrappers.<RepairInfo>lambdaUpdate()
                .set(RepairInfo::getRepairStatus, S_DONE)
                .set(RepairInfo::getTotalPrice, totalPrice)
                .set(RepairInfo::getRepairDate, now)
                .eq(RepairInfo::getId, id));
        repairInfoService.repairAnalyze(old.getHousesId());
        writeLog(old, oldStatus, S_DONE, "完工",
                StrUtil.isBlank(remark) ? "维修完成，费用 " + totalPrice + " 元" : remark);
        return R.ok(true);
    }

    /**
     * 取消工单：待派单 / 已派单 → 已取消（业主只能取消自己的）
     */
    @Transactional(rollbackFor = Exception.class)
    @PostMapping("/cancel")
    public R cancel(Integer id, String remark) {
        User current = CurrentUserUtil.getCurrentUser();
        if (current == null) {
            return R.error("登录已失效，请重新登录");
        }
        RepairInfo old = repairInfoService.getById(id);
        if (old == null) {
            return R.error("工单不存在");
        }
        if (CurrentUserUtil.isOwner(current)) {
            OwnerInfo ownerInfo = ownerInfoService.getOne(Wrappers.<OwnerInfo>lambdaQuery()
                    .eq(OwnerInfo::getUserId, current.getUserId().intValue()), false);
            if (ownerInfo == null || !ownerInfo.getId().equals(old.getUserId())) {
                return R.error("只能取消自己的报修");
            }
        }
        int oldStatus = old.getRepairStatus() == null ? S_PENDING : old.getRepairStatus();
        String invalid = checkTransition(oldStatus, S_CANCELED);
        if (invalid != null) {
            return R.error(invalid);
        }
        repairInfoService.update(Wrappers.<RepairInfo>lambdaUpdate()
                .set(RepairInfo::getRepairStatus, S_CANCELED)
                .eq(RepairInfo::getId, id));
        writeLog(old, oldStatus, S_CANCELED, "取消",
                StrUtil.isBlank(remark) ? "工单已取消" : remark);
        return R.ok(true);
    }

    /**
     * 工单流转时间轴
     */
    @GetMapping("/timeline")
    public R timeline(Integer repairId) {
        if (repairId == null) {
            return R.error("工单ID不能为空");
        }
        return R.ok(repairLogService.list(Wrappers.<RepairLog>lambdaQuery()
                .eq(RepairLog::getRepairId, repairId)
                .orderByAsc(RepairLog::getId)));
    }

    /**
     * 状态流转校验，返回 null 表示允许
     */
    private String checkTransition(int from, int to) {
        switch (to) {
            case S_DISPATCHED:
                return from == S_PENDING ? null : "只有待派单的工单才能派单";
            case S_REPAIRING:
                return from == S_DISPATCHED ? null : "只有已派单的工单才能接单";
            case S_DONE:
                return (from == S_REPAIRING || from == S_DISPATCHED) ? null : "只有维修中或已派单的工单才能完工";
            case S_CANCELED:
                return (from == S_PENDING || from == S_DISPATCHED) ? null : "维修已开始的工单不能取消";
            case S_PENDING:
                return "工单状态不能回退";
            default:
                return "非法的工单状态";
        }
    }

    private String actionOf(int status) {
        switch (status) {
            case S_DISPATCHED:
                return "派单";
            case S_REPAIRING:
                return "接单";
            case S_DONE:
                return "完工";
            case S_CANCELED:
                return "取消";
            default:
                return "提交";
        }
    }

    private void writeLog(RepairInfo repair, Integer from, Integer to, String action, String remark) {
        User current = CurrentUserUtil.getCurrentUser();
        RepairLog log = new RepairLog();
        log.setRepairId(repair.getId());
        log.setOrderCode(repair.getCode());
        log.setFromStatus(from);
        log.setToStatus(to);
        log.setAction(action);
        if (current != null) {
            log.setOperatorId(current.getUserId().intValue());
            log.setOperatorName(current.getUsername());
        }
        log.setRemark(remark);
        log.setCreateDate(DateUtil.formatDateTime(new Date()));
        repairLogService.save(log);
    }

}
