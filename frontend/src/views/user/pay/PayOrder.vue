<template>
  <div class="pay-page">
    <div class="pay-header">
      <span class="brand">公寓报修系统</span>
      <span class="sub">收银台</span>
    </div>

    <div class="pay-body" v-if="loading">
      <a-spin tip="加载支付信息..."/>
    </div>

    <div class="pay-body" v-else-if="loadError">
      <a-result status="warning" :title="loadError">
        <template slot="extra">
          <a-button type="primary" @click="back">返回</a-button>
        </template>
      </a-result>
    </div>

    <div class="pay-body" v-else-if="paid">
      <a-card :bordered="false" class="pay-card">
        <a-result status="success" title="支付成功" :sub-title="'支付金额 ¥' + amountText">
          <template slot="extra">
            <a-button type="primary" @click="back">返回我的报修</a-button>
          </template>
        </a-result>
        <div class="order-code">支付单号：{{ pay.payNo }}</div>
      </a-card>
    </div>

    <div class="pay-body" v-else>
      <a-card :bordered="false" class="pay-card">
        <div class="amount">
          <span class="symbol">¥</span>
          <span class="num">{{ amountText }}</span>
        </div>
        <div class="countdown">支付剩余时间 {{ countdownText }}</div>

        <a-divider/>

        <div class="info-row"><span class="label">工单编号</span><span>{{ repair.code }}</span></div>
        <div class="info-row"><span class="label">报修内容</span><span class="ellipsis">{{ repair.content }}</span></div>
        <div class="info-row"><span class="label">维修类型</span><span>{{ repairTypeText }}</span></div>
        <div class="info-row"><span class="label">支付单号</span><span>{{ pay.payNo }}</span></div>

        <a-divider/>

        <div class="channel-title">支付方式</div>
        <a-radio-group v-model="channel" class="channel-group">
          <a-radio-button value="alipay">支付宝</a-radio-button>
          <a-radio-button value="wechat">微信支付</a-radio-button>
        </a-radio-group>

        <a-button
          type="primary"
          size="large"
          block
          class="pay-btn"
          :loading="paying"
          @click="doPay">
          确认支付 ¥{{ amountText }}
        </a-button>
        <div class="tip">演示环境：点击「确认支付」即视为支付成功，不会发生真实扣款</div>
      </a-card>
    </div>
  </div>
</template>

<script>
const REPAIR_TYPE = {
  1: '上下水管道',
  2: '落水管',
  3: '水箱',
  4: '天线',
  5: '供电线路',
  6: '通讯线路',
  7: '照明',
  8: '供气线路',
  9: '消防设施'
}

export default {
  name: 'PayOrder',
  data () {
    return {
      loading: true,
      loadError: '',
      paying: false,
      paid: false,
      channel: 'alipay',
      pay: {},
      repair: {},
      leftSeconds: 15 * 60,
      timer: null
    }
  },
  computed: {
    amountText () {
      const amount = this.pay.amount === undefined || this.pay.amount === null ? 0 : this.pay.amount
      return Number(amount).toFixed(2)
    },
    repairTypeText () {
      return REPAIR_TYPE[this.repair.repairType] || '-'
    },
    countdownText () {
      const m = Math.floor(this.leftSeconds / 60)
      const s = this.leftSeconds % 60
      return `${m}:${s < 10 ? '0' + s : s}`
    }
  },
  created () {
    this.payNo = this.$route.params.payNo
    this.loadDetail()
  },
  beforeDestroy () {
    if (this.timer) {
      clearInterval(this.timer)
    }
  },
  methods: {
    loadDetail () {
      this.$get('/cos/pay/detail', {payNo: this.payNo}).then((r) => {
        this.loading = false
        if (r.data.code !== 0) {
          this.loadError = r.data.msg || '支付单不存在'
          return
        }
        // /cos/pay/detail 返回 {msg, pay, repair}，兼容包一层 data 的情况
        const data = r.data.data || r.data || {}
        this.pay = data.pay || {}
        this.repair = data.repair || {}
        if (this.pay.status === 1) {
          this.paid = true
          return
        }
        this.startCountdown()
      }).catch(() => {
        this.loading = false
        this.loadError = '加载支付信息失败，请返回重试'
      })
    },
    startCountdown () {
      this.timer = setInterval(() => {
        if (this.leftSeconds <= 0) {
          clearInterval(this.timer)
          this.timer = null
          this.$message.warning('支付超时，请重新发起支付')
          this.back()
          return
        }
        this.leftSeconds -= 1
      }, 1000)
    },
    doPay () {
      if (this.paying) {
        return
      }
      this.paying = true
      this.$post('/cos/pay/mock', {payNo: this.pay.payNo, channel: this.channel}).then((r) => {
        this.paying = false
        if (r.data.code !== 0) {
          this.$message.error(r.data.msg || '支付失败')
          return
        }
        if (this.timer) {
          clearInterval(this.timer)
          this.timer = null
        }
        this.paid = true
      }).catch(() => {
        this.paying = false
        this.$message.error('支付失败，请重试')
      })
    },
    back () {
      this.$router.push('/u/repair')
    }
  }
}
</script>

<style scoped>
.pay-page {
  min-height: 100vh;
  background: #f0f2f5;
  padding-bottom: 40px;
}

.pay-header {
  height: 60px;
  line-height: 60px;
  background: #fff;
  padding: 0 32px;
  box-shadow: 0 1px 4px rgba(0, 21, 41, 0.08);

  .brand {
    font-size: 18px;
    font-weight: 600;
    color: #1890ff;
    letter-spacing: 1px;
  }

  .sub {
    margin-left: 12px;
    color: rgba(0, 0, 0, .45);
  }
}

.pay-body {
  max-width: 560px;
  margin: 40px auto 0;
}

.pay-card {
  border-radius: 8px;
}

.amount {
  text-align: center;
  margin-top: 8px;

  .symbol {
    font-size: 22px;
    vertical-align: top;
    line-height: 48px;
  }

  .num {
    font-size: 44px;
    font-weight: 600;
    margin-left: 4px;
  }
}

.countdown {
  text-align: center;
  margin-top: 6px;
  color: rgba(0, 0, 0, .45);
  font-size: 13px;
}

.info-row {
  display: flex;
  justify-content: space-between;
  padding: 6px 0;
  font-size: 14px;

  .label {
    color: rgba(0, 0, 0, .45);
    margin-right: 16px;
    flex: none;
  }

  .ellipsis {
    overflow: hidden;
    text-overflow: ellipsis;
    white-space: nowrap;
  }
}

.channel-title {
  font-size: 14px;
  color: rgba(0, 0, 0, .65);
  margin-bottom: 12px;
}

.channel-group {
  width: 100%;
  margin-bottom: 24px;
}

.pay-btn {
  height: 48px;
  font-size: 16px;
}

.tip {
  margin-top: 12px;
  text-align: center;
  font-size: 12px;
  color: rgba(0, 0, 0, .35);
}

.order-code {
  text-align: center;
  color: rgba(0, 0, 0, .45);
  font-size: 13px;
}
</style>
