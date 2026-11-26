<template>
  <div class="page-wrap">
    <div class="page-banner" style="background: linear-gradient(135deg, #1f9d55 0%, #7ac142 100%)">
      <div>
        <div class="banner-title">费用支付</div>
        <div class="banner-desc">维修费用支付记录，随时查看结算状态</div>
      </div>
      <a-icon class="banner-icon" type="pay-circle-o"/>
    </div>
    <a-card :bordered="false" class="card-area">

    <div class="operator">
      <a-button type="primary" icon="reload" @click="load">刷新</a-button>
    </div>
    <a-table
      ref="TableInfo"
      :columns="columns"
      :rowKey="record => record.id"
      :dataSource="dataSource"
      :pagination="pagination"
      :loading="loading"
      @change="handleTableChange">
      <template slot="statusShow" slot-scope="text">
        <a-tag v-if="text === 1" color="green">已支付</a-tag>
        <a-tag v-else-if="text === 2" color="red">已关闭</a-tag>
        <a-tag v-else color="orange">待支付</a-tag>
      </template>
      <template slot="channelShow" slot-scope="text">
        <span v-if="text === 'wechat'">微信支付</span>
        <span v-else>支付宝</span>
      </template>
      <template slot="operation" slot-scope="text, record">
        <a v-if="record.status === 0" @click="goPay(record)">去支付</a>
        <span v-else>- -</span>
      </template>
    </a-table>
  </a-card>
  </div>
</template>

<script>
export default {
  name: 'Pay',
  data () {
    return {
      dataSource: [],
      loading: false,
      pagination: {
        defaultCurrent: 1,
        defaultPageSize: 10,
        showQuickJumper: true,
        showSizeChanger: true,
        pageSizeOptions: ['10', '20', '30', '50'],
        showTotal: (total, range) => `显示 ${range[0]} ~ ${range[1]} 条记录，共 ${total} 条记录`,
        total: 0
      }
    }
  },
  computed: {
    columns () {
      return [
        {title: '支付单号', dataIndex: 'payNo', ellipsis: true},
        {title: '工单编号', dataIndex: 'orderCode', ellipsis: true},
        {
          title: '金额（元）',
          dataIndex: 'amount',
          customRender: (text) => (text === null || text === undefined ? '0.00' : Number(text).toFixed(2))
        },
        {title: '支付方式', dataIndex: 'channel', scopedSlots: {customRender: 'channelShow'}},
        {title: '状态', dataIndex: 'status', scopedSlots: {customRender: 'statusShow'}},
        {title: '支付时间', dataIndex: 'payTime'},
        {title: '创建时间', dataIndex: 'createDate'},
        {title: '操作', dataIndex: 'operation', scopedSlots: {customRender: 'operation'}}
      ]
    }
  },
  mounted () {
    this.load()
  },
  methods: {
    load () {
      this.loading = true
      this.$get('/cos/pay/records', {
        current: this.pagination.current || this.pagination.defaultCurrent,
        size: this.pagination.pageSize || this.pagination.defaultPageSize
      }).then((r) => {
        const data = r.data.data || {}
        this.dataSource = data.records || []
        this.pagination = Object.assign({}, this.pagination, {total: data.total || 0})
        this.loading = false
      }).catch(() => {
        this.loading = false
      })
    },
    handleTableChange (pagination) {
      this.pagination = Object.assign({}, this.pagination, pagination)
      this.load()
    },
    goPay (record) {
      this.$router.push({path: '/pay/' + record.payNo})
    }
  }
}
</script>

<style scoped>
.card-area {
  width: 100%;
}

.operator {
  margin-bottom: 16px;
}

.page-banner {
  display: flex;
  align-items: center;
  justify-content: space-between;
  color: #fff;
  border-radius: 8px;
  padding: 16px 26px;
  margin-bottom: 16px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, .12);

  .banner-title {
    font-size: 18px;
    font-weight: 600;
    letter-spacing: 1px;
  }

  .banner-desc {
    margin-top: 6px;
    font-size: 13px;
    opacity: .85;
  }

  .banner-icon {
    font-size: 40px;
    opacity: .3;
  }
}

</style>
