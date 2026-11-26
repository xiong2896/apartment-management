package cc.mrbird.febs.cos.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.experimental.Accessors;

import java.io.Serializable;
import java.math.BigDecimal;

/**
 * 支付单（模拟支付，流程参考苍穹外卖：下单 → 待支付 → 支付成功）
 *
 * @author FanK
 */
@Data
@EqualsAndHashCode(callSuper = false)
@Accessors(chain = true)
@TableName("t_pay_record")
public class PayRecord implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(value = "ID", type = IdType.AUTO)
    private Integer id;

    /**
     * 支付单号
     */
    private String payNo;

    /**
     * 关联工单号
     */
    private String orderCode;

    /**
     * 付款人（系统用户 id）
     */
    private Integer userId;

    /**
     * 支付金额
     */
    private BigDecimal amount;

    /**
     * 支付方式 alipay / wechat
     */
    private String channel;

    /**
     * 支付状态 0.待支付 1.已支付 2.已关闭
     */
    private Integer status;

    /**
     * 交易标题
     */
    private String subject;

    /**
     * 支付完成时间
     */
    private String payTime;

    /**
     * 创建时间
     */
    private String createDate;
}
