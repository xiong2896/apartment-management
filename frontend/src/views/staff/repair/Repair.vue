<template>
  <a-card :bordered="false" class="card-area">
    <div :class="advanced ? 'search' : null">
      <!-- 搜索区域 -->
      <a-form layout="horizontal">
        <a-row :gutter="15">
          <div :class="advanced ? null: 'fold'">
            <a-col :md="6" :sm="24">
              <a-form-item
                label="用户姓名"
                :labelCol="{span: 5}"
                :wrapperCol="{span: 18, offset: 1}">
                <a-input v-model="queryParams.name"/>
              </a-form-item>
            </a-col>
            <a-col :md="6" :sm="24">
              <a-form-item
                label="联系方式"
                :labelCol="{span: 5}"
                :wrapperCol="{span: 18, offset: 1}">
                <a-input v-model="queryParams.phone"/>
              </a-form-item>
            </a-col>
            <a-col :md="6" :sm="24">
              <a-form-item
                label="维修状态"
                :labelCol="{span: 5}"
                :wrapperCol="{span: 18, offset: 1}">
                <a-select v-model="queryParams.repairStatus" allowClear>
                  <a-select-option value="0">待派单</a-select-option>
                  <a-select-option value="1">已派单</a-select-option>
                  <a-select-option value="3">维修中</a-select-option>
                  <a-select-option value="2">已完成</a-select-option>
                  <a-select-option value="4">已取消</a-select-option>
                </a-select>
              </a-form-item>
            </a-col>
          </div>
          <span style="float: right; margin-top: 3px;">
            <a-button type="primary" @click="search">查询</a-button>
            <a-button style="margin-left: 8px" @click="reset">重置</a-button>
          </span>
        </a-row>
      </a-form>
    </div>
    <div>
      <div class="operator">
<!--        <a-button @click="batchDelete">删除</a-button>-->
      </div>
      <!-- 表格区域 -->
      <a-table ref="TableInfo"
               :columns="columns"
               :rowKey="record => record.id"
               :dataSource="dataSource"
               :pagination="pagination"
               :loading="loading"
               :rowSelection="{selectedRowKeys: selectedRowKeys, onChange: onSelectChange}"
               :scroll="{ x: 900 }"
               @change="handleTableChange">
        <template slot="codeShow" slot-scope="text, record">
          <template>
            <a-badge status="processing"/>
            {{ record.code }}
          </template>
        </template>
        <template slot="contentShow" slot-scope="text, record">
          <template>
            <a-tooltip>
              <template slot="title">
                {{ record.content }}
              </template>
              {{ record.content.slice(0, 10) }} ...
            </a-tooltip>
          </template>
        </template>
        <template slot="addressShow" slot-scope="text, record">
          <template>
            <a-tooltip>
              <template slot="title">
                {{ record.address }}
              </template>
              {{ record.address.slice(0, 10) }} ...
            </a-tooltip>
          </template>
        </template>
        <template slot="operation" slot-scope="text, record">
          <div class="op-cell">
            <a v-if="record.repairStatus === 1" @click="acceptOrder(record)">接单</a>
            <a v-if="record.repairStatus === 3" @click="openFinish(record)">完工</a>
            <a-tooltip v-if="record.repairStatus !== 1 && record.repairStatus !== 3" title="编辑工单">
              <a-icon type="form" class="op-icon" @click="edit(record)"></a-icon>
            </a-tooltip>
            <a @click="openTimeline(record)">进度</a>
          </div>
        </template>
      </a-table>
    </div>

    <a-modal v-model="finishVisible" title="提交完工" okText="确认完工" cancelText="取消" @ok="doFinish">
      <a-form layout="vertical">
        <a-form-item label="维修费用（元）">
          <a-input-number v-model="finishPrice" :min="0" :precision="2" style="width: 100%" placeholder="请填写本次维修费用"/>
        </a-form-item>
        <a-form-item label="维修说明（选填）">
          <a-textarea v-model="finishRemark" :rows="3" placeholder="例如：更换水龙头一只，已测试无渗漏"/>
        </a-form-item>
      </a-form>
    </a-modal>

    <a-modal v-model="timelineVisible" title="工单进度" :footer="null" width="620">
      <a-timeline v-if="timeline.length">
        <a-timeline-item v-for="log in timeline" :key="log.id" :color="timelineColor(log.action)">
          <div><b>{{ log.action }}</b>
            <span style="color: #999;font-size: 12px;margin-left: 8px">{{ log.createDate }}</span>
          </div>
          <div style="color: #666;font-size: 13px;margin-top: 2px">{{ log.remark }}</div>
        </a-timeline-item>
      </a-timeline>
      <div v-else style="color: #999;text-align: center;padding: 20px 0">暂无流转记录</div>
    </a-modal>
    <repair-add
      v-if="repairAdd.visiable"
      @close="handleRepairAddClose"
      @success="handleRepairAddSuccess"
      :repairAddVisiable="repairAdd.visiable">
    </repair-add>
    <repair-edit
      ref="repairEdit"
      @close="handleRepairEditClose"
      @success="handleRepairEditSuccess"
      :repairData="repairEdit.data"
      :repairEditVisiable="repairEdit.visiable">
    </repair-edit>
    <repair-view
      @close="handleRepairViewClose"
      :repairShow="repairView.visiable"
      :repairData="repairView.data">
    </repair-view>
  </a-card>
</template>

<script>
import RangeDate from '@/components/datetime/RangeDate'
import RepairAdd from './RepairAdd'
import RepairEdit from './RepairEdit'
import RepairView from './RepairView'
import {mapState} from 'vuex'
import moment from 'moment'
moment.locale('zh-cn')

export default {
  name: 'repair',
  components: {RepairAdd, RepairEdit, RepairView, RangeDate},
  data () {
    return {
      advanced: false,
      repairAdd: {
        visiable: false
      },
      repairEdit: {
        visiable: false,
        data: null
      },
      repairView: {
        visiable: false,
        data: null
      },
      queryParams: {},
      filteredInfo: null,
      sortedInfo: null,
      paginationInfo: null,
      dataSource: [],
      selectedRowKeys: [],
      loading: false,
      finishVisible: false,
      finishPrice: undefined,
      finishRemark: '',
      finishRecord: null,
      timelineVisible: false,
      timeline: [],
      pagination: {
        pageSizeOptions: ['10', '20', '30', '40', '100'],
        defaultCurrent: 1,
        defaultPageSize: 10,
        showQuickJumper: true,
        showSizeChanger: true,
        showTotal: (total, range) => `显示 ${range[0]} ~ ${range[1]} 条记录，共 ${total} 条记录`
      },
      userList: []
    }
  },
  computed: {
    ...mapState({
      currentUser: state => state.account.user
    }),
    columns () {
      return [{
        title: '维修编号',
        dataIndex: 'code',
        ellipsis: true,
        scopedSlots: {customRender: 'codeShow'}
      }, {
        title: '求助人',
        ellipsis: true,
        dataIndex: 'name'
      }, {
        title: '紧急程度',
        dataIndex: 'repairLevel',
        customRender: (text, row, index) => {
          switch (text) {
            case '1':
              return <a-tag>急</a-tag>
            case '2':
              return <a-tag>重</a-tag>
            case '3':
              return <a-tag>轻</a-tag>
            case '4':
              return <a-tag>缓</a-tag>
            default:
              return '- -'
          }
        }
      }, {
        title: '联系方式',
        ellipsis: true,
        dataIndex: 'phone'
      }, {
        title: '维修类型',
        dataIndex: 'repairType',
        customRender: (text, row, index) => {
          switch (text) {
            case '1':
              return <a-tag>上下水管道</a-tag>
            case '2':
              return <a-tag>落水管</a-tag>
            case '3':
              return <a-tag>水箱</a-tag>
            case '4':
              return <a-tag>天线</a-tag>
            case '5':
              return <a-tag>供电线路</a-tag>
            case '6':
              return <a-tag>通讯线路</a-tag>
            case '7':
              return <a-tag>照明</a-tag>
            case '8':
              return <a-tag>供气线路</a-tag>
            case '9':
              return <a-tag>消防设施</a-tag>
            default:
              return '- -'
          }
        }
      }, {
        title: '维修内容',
        dataIndex: 'content',
        ellipsis: true,
        scopedSlots: {customRender: 'contentShow'}
      }, {
        title: '房屋地址',
        dataIndex: 'address',
        ellipsis: true,
        scopedSlots: {customRender: 'addressShow'}
      }, {
        title: '照片',
        dataIndex: 'images',
        customRender: (text, record, index) => {
          if (!record.images) return <a-avatar shape="square" icon="user" />
          return <a-popover>
            <template slot="content">
              <a-avatar shape="square" size={132} icon="user" src={ 'http://127.0.0.1:9527/imagesWeb/' + record.images.split(',')[0] } />
            </template>
            <a-avatar shape="square" icon="user" src={ 'http://127.0.0.1:9527/imagesWeb/' + record.images.split(',')[0] } />
          </a-popover>
        }
      }, {
        title: '维修状态',
        dataIndex: 'repairStatus',
        customRender: (text, row, index) => {
          switch (text) {
            case 0:
              return <a-tag>未派修</a-tag>
            case 1:
              return <a-tag color="yellow">已派修</a-tag>
            case 2:
              return <a-tag color="green">已完成</a-tag>
            case 3:
              return <a-tag color="blue">维修中</a-tag>
            case 4:
              return <a-tag color="red">已取消</a-tag>
            default:
              return '- -'
          }
        }
      }, {
        title: '创建时间',
        dataIndex: 'createDate',
        ellipsis: true,
        customRender: (text, row, index) => {
          if (text !== null) {
            return text
          } else {
            return '- -'
          }
        }
      }, {
        title: '操作',
        dataIndex: 'operation',
        width: 170,
        scopedSlots: {customRender: 'operation'}
      }]
    }
  },
  mounted () {
    this.fetch()
  },
  methods: {
    acceptOrder (record) {
      this.$post('/cos/repair-info/accept', {id: record.id}).then((r) => {
        if (r.data.code !== 0) {
          this.$message.error(r.data.msg || '接单失败')
          return
        }
        this.$message.success('接单成功，请尽快上门维修')
        this.search()
      }).catch(() => this.$message.error('接单失败'))
    },
    openFinish (record) {
      this.finishRecord = record
      this.finishPrice = record.totalPrice
      this.finishRemark = ''
      this.finishVisible = true
    },
    doFinish () {
      if (this.finishPrice === undefined || this.finishPrice === null || this.finishPrice === '') {
        this.$message.warning('请填写维修费用')
        return
      }
      this.$post('/cos/repair-info/finish', {
        id: this.finishRecord.id,
        totalPrice: this.finishPrice,
        remark: this.finishRemark
      }).then((r) => {
        if (r.data.code !== 0) {
          this.$message.error(r.data.msg || '完工提交失败')
          return
        }
        this.finishVisible = false
        this.$message.success('已提交完工，等待业主支付')
        this.search()
      }).catch(() => this.$message.error('完工提交失败'))
    },
    openTimeline (record) {
      this.$get('/cos/repair-info/timeline', {repairId: record.id}).then((r) => {
        this.timeline = r.data.data || []
        this.timelineVisible = true
      })
    },
    timelineColor (action) {
      switch (action) {
        case '提交':
          return 'blue'
        case '派单':
          return 'orange'
        case '接单':
          return 'purple'
        case '完工':
          return 'green'
        case '取消':
          return 'red'
        default:
          return 'gray'
      }
    },
    view (row) {
      this.repairView.data = row
      this.repairView.visiable = true
    },
    handleRepairViewClose () {
      this.repairView.visiable = false
    },
    onSelectChange (selectedRowKeys) {
      this.selectedRowKeys = selectedRowKeys
    },
    toggleAdvanced () {
      this.advanced = !this.advanced
    },
    add () {
      this.repairAdd.visiable = true
    },
    handleRepairAddClose () {
      this.repairAdd.visiable = false
    },
    handleRepairAddSuccess () {
      this.repairAdd.visiable = false
      this.$message.success('新增成功')
      this.search()
    },
    edit (record) {
      this.repairEdit.data = record
      this.repairEdit.visiable = true
    },
    handleRepairEditClose () {
      this.repairEdit.visiable = false
    },
    handleRepairEditSuccess () {
      this.repairEdit.visiable = false
      this.$message.success('修改成功')
      this.search()
    },
    handleDeptChange (value) {
      this.queryParams.deptId = value || ''
    },
    batchDelete () {
      if (!this.selectedRowKeys.length) {
        this.$message.warning('请选择需要删除的记录')
        return
      }
      let that = this
      this.$confirm({
        title: '确定删除所选中的记录?',
        content: '当您点击确定按钮后，这些记录将会被彻底删除',
        centered: true,
        onOk () {
          let ids = that.selectedRowKeys.join(',')
          that.$delete('/cos/repair-info/' + ids).then(() => {
            that.$message.success('删除成功')
            that.selectedRowKeys = []
            that.search()
          })
        },
        onCancel () {
          that.selectedRowKeys = []
        }
      })
    },
    search () {
      let {sortedInfo, filteredInfo} = this
      let sortField, sortOrder
      // 获取当前列的排序和列的过滤规则
      if (sortedInfo) {
        sortField = sortedInfo.field
        sortOrder = sortedInfo.order
      }
      this.fetch({
        sortField: sortField,
        sortOrder: sortOrder,
        ...this.queryParams,
        ...filteredInfo
      })
    },
    reset () {
      // 取消选中
      this.selectedRowKeys = []
      // 重置分页
      this.$refs.TableInfo.pagination.current = this.pagination.defaultCurrent
      if (this.paginationInfo) {
        this.paginationInfo.current = this.pagination.defaultCurrent
        this.paginationInfo.pageSize = this.pagination.defaultPageSize
      }
      // 重置列过滤器规则
      this.filteredInfo = null
      // 重置列排序规则
      this.sortedInfo = null
      // 重置查询参数
      this.queryParams = {}
      this.fetch()
    },
    handleTableChange (pagination, filters, sorter) {
      // 将这三个参数赋值给Vue data，用于后续使用
      this.paginationInfo = pagination
      this.filteredInfo = filters
      this.sortedInfo = sorter

      this.fetch({
        sortField: sorter.field,
        sortOrder: sorter.order,
        ...this.queryParams,
        ...filters
      })
    },
    fetch (params = {}) {
      // 显示loading
      this.loading = true
      if (this.paginationInfo) {
        // 如果分页信息不为空，则设置表格当前第几页，每页条数，并设置查询分页参数
        this.$refs.TableInfo.pagination.current = this.paginationInfo.current
        this.$refs.TableInfo.pagination.pageSize = this.paginationInfo.pageSize
        params.size = this.paginationInfo.pageSize
        params.current = this.paginationInfo.current
      } else {
        // 如果分页信息为空，则设置为默认值
        params.size = this.pagination.defaultPageSize
        params.current = this.pagination.defaultCurrent
      }
      if (params.repairStatus === undefined) {
        delete params.repairStatus
      }
      params.staffId = this.currentUser.userId
      this.$get('/cos/repair-info/page', {
        ...params
      }).then((r) => {
        let data = r.data.data
        const pagination = {...this.pagination}
        pagination.total = data.total
        this.dataSource = data.records
        this.pagination = pagination
        // 数据加载完毕，关闭loading
        this.loading = false
      })
    }
  },
  watch: {}
}
</script>
<style lang="less" scoped>
@import "../../../../static/less/Common";

.op-cell {
  display: flex;
  align-items: center;
  justify-content: flex-end;
  white-space: nowrap;

  > * {
    margin-left: 14px;
  }

  > *:first-child {
    margin-left: 0;
  }

  .op-icon {
    cursor: pointer;
    font-size: 16px;
    color: #1890ff;
  }
}
</style>
