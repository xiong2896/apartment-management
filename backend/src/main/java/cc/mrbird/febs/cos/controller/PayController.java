package cc.mrbird.febs.cos.controller;

import cc.mrbird.febs.common.utils.CurrentUserUtil;
import cc.mrbird.febs.common.utils.R;
import cc.mrbird.febs.cos.entity.AlipayBean;
import cc.mrbird.febs.cos.entity.PayRecord;
import cc.mrbird.febs.cos.entity.RepairInfo;
import cc.mrbird.febs.cos.service.IPayRecordService;
import cc.mrbird.febs.cos.service.IRepairInfoService;
import cc.mrbird.febs.cos.service.PayService;
import cc.mrbird.febs.system.domain.User;
import cn.hutool.core.date.DateUtil;
import cn.hutool.core.util.StrUtil;
import com.alipay.api.AlipayApiException;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.math.BigDecimal;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;

/**
 * 支付接口（模拟支付，流程参考苍穹外卖：创建支付单 → 收银台 → 确认支付 → 回写工单）
 *
 * @author FanK
 */
@RestController
@RequestMapping("/cos/pay")
public class PayController {

    @Autowired
    private PayService payService;

    @Autowired
    private IPayRecordService payRecordService;

    @Autowired
    private IRepairInfoService repairInfoService;

    /**
     * 创建支付单（工单完工后调用；同一工单重复创建会复用未支付的单据）
     *
     * @param orderCode 工单编号
     * @return 支付单信息
     */
    @PostMapping("/create")
    public R create(String orderCode) {
        User current = CurrentUserUtil.getCurrentUser();
        if (current == null) {
            return R.error("登录已失效，请重新登录");
        }
        if (StrUtil.isBlank(orderCode)) {
            return R.error("工单编号不能为空");
        }
        RepairInfo repair = repairInfoService.getOne(Wrappers.<RepairInfo>lambdaQuery().eq(RepairInfo::getCode, orderCode));
        if (repair == null) {
            return R.error("工单不存在");
        }
        if (StrUtil.isNotEmpty(repair.getPayDate())) {
            return R.error("该工单已支付，无需重复支付");
        }
        if (repair.getRepairStatus() == null || repair.getRepairStatus() != 2) {
            return R.error("工单尚未完工，暂不能支付");
        }
        PayRecord exist = payRecordService.getOne(Wrappers.<PayRecord>lambdaQuery()
                .eq(PayRecord::getOrderCode, orderCode)
                .eq(PayRecord::getStatus, 0)
                .orderByDesc(PayRecord::getId)
                .last("limit 1"), false);
        if (exist != null) {
            return R.ok(exist);
        }
        BigDecimal amount = repair.getTotalPrice() == null ? BigDecimal.ZERO : repair.getTotalPrice();
        PayRecord record = new PayRecord();
        record.setPayNo("PAY" + System.currentTimeMillis());
        record.setOrderCode(orderCode);
        record.setUserId(current.getUserId().intValue());
        record.setAmount(amount);
        record.setChannel("alipay");
        record.setStatus(0);
        record.setSubject("维修费用 - " + orderCode);
        record.setCreateDate(DateUtil.formatDateTime(new Date()));
        payRecordService.save(record);
        return R.ok(record);
    }

    /**
     * 支付单详情（收银台展示用）
     *
     * @param payNo 支付单号
     * @return 支付单 + 工单摘要
     */
    @GetMapping("/detail")
    public R detail(String payNo) {
        PayRecord record = payRecordService.getOne(Wrappers.<PayRecord>lambdaQuery().eq(PayRecord::getPayNo, payNo));
        if (record == null) {
            return R.error("支付单不存在");
        }
        RepairInfo repair = repairInfoService.getOne(Wrappers.<RepairInfo>lambdaQuery().eq(RepairInfo::getCode, record.getOrderCode()));
        Map<String, Object> result = new HashMap<>(4);
        result.put("pay", record);
        result.put("repair", repair);
        return R.ok(result);
    }

    /**
     * 模拟支付：点“确认支付”直接成功
     *
     * @param payNo   支付单号
     * @param channel 支付方式
     * @return 结果
     */
    @PostMapping("/mock")
    public R mock(String payNo, String channel) {
        PayRecord record = payRecordService.getOne(Wrappers.<PayRecord>lambdaQuery().eq(PayRecord::getPayNo, payNo));
        if (record == null) {
            return R.error("支付单不存在");
        }
        if (record.getStatus() != null && record.getStatus() == 1) {
            return R.ok(true);
        }
        String now = DateUtil.formatDateTime(new Date());
        record.setStatus(1);
        record.setChannel(StrUtil.isBlank(channel) ? "alipay" : channel);
        record.setPayTime(now);
        payRecordService.updateById(record);
        // 回写工单支付时间，前端据此放行“评价 / 投诉”
        repairInfoService.update(Wrappers.<RepairInfo>lambdaUpdate()
                .set(RepairInfo::getPayDate, now)
                .eq(RepairInfo::getCode, record.getOrderCode()));
        return R.ok(true);
    }

    /**
     * 支付记录分页（非管理员只看自己的）
     *
     * @param page 分页
     * @return 结果
     */
    @GetMapping("/records")
    public R records(Page<PayRecord> page) {
        User current = CurrentUserUtil.getCurrentUser();
        if (current == null) {
            return R.error("登录已失效，请重新登录");
        }
        LambdaQueryWrapper<PayRecord> wrapper = Wrappers.<PayRecord>lambdaQuery().orderByDesc(PayRecord::getId);
        if (!CurrentUserUtil.isAdmin(current)) {
            wrapper.eq(PayRecord::getUserId, current.getUserId().intValue());
        }
        return R.ok(payRecordService.page(page, wrapper));
    }

    /**
     * 阿里支付（保留原接口，前端当前走模拟支付，不调用）
     *
     * @param outTradeNo  订单编号
     * @param subject     备注
     * @param totalAmount 付款金额
     * @param body        主体
     * @return 结果
     * @throws AlipayApiException 异常信息
     */
    @PostMapping(value = "/alipay")
    public R alipay(String outTradeNo, String subject, String totalAmount, String body) throws AlipayApiException {
        AlipayBean alipayBean = new AlipayBean();
        alipayBean.setOut_trade_no(outTradeNo);
        alipayBean.setSubject(subject);
        alipayBean.setTotal_amount(totalAmount);
        alipayBean.setBody(body);
        String result = payService.aliPay(alipayBean);
        return R.ok(result);
    }

}
