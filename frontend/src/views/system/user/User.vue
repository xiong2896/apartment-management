<template>
  <a-card :bordered="false" class="staff-page">
    <!-- 搜索区 -->
    <div class="search-bar">
      <div class="search-item">
        <span class="search-label">员工账号</span>
        <a-input v-model="queryParams.username" placeholder="请输入员工账号" allowClear/>
      </div>
      <div class="search-item">
        <span class="search-label">所属部门</span>
        <dept-input-tree @change="handleDeptChange" ref="deptTree"></dept-input-tree>
      </div>
      <div class="search-actions">
        <a-button type="primary" icon="search" @click="search">查询</a-button>
        <a-button style="margin-left: 8px" @click="reset">重置</a-button>
      </div>
    </div>

    <!-- 工具条 -->
    <div class="toolbar">
      <a-button type="primary" icon="plus" @click="add" v-hasPermission="['user:add']">新增员工</a-button>
      <a-tag color="blue" class="total-tag">员工总数：{{ pagination.total || 0 }}</a-tag>
      <div class="toolbar-right">
        <a @click="batchDelete" v-hasPermission="['user:delete']">删除</a>
        <a-divider type="vertical"/>
        <a @click="resetPassword" v-hasPermission="['user:reset']">密码重置</a>
        <a-divider type="vertical"/>
        <a @click="exportExcel" v-hasPermission="['user:export']">导出Excel</a>
      </div>
    </div>

    <!-- 表格区域 -->
    <a-table ref="TableInfo"
             :columns="columns"
             :dataSource="dataSource"
             :pagination="pagination"
             :loading="loading"
             :rowSelection="{selectedRowKeys: selectedRowKeys, onChange: onSelectChange}"
             @change="handleTableChange">
      <template slot="status" slot-scope="text">
        <a-tag :color="text === '1' ? 'green' : 'red'">{{ text === '1' ? '启用' : '禁用' }}</a-tag>
      </template>
      <template slot="operation" slot-scope="text, record">
        <a v-hasPermission="['user:update']" @click="edit(record)">编辑</a>
        <a-divider type="vertical"/>
        <a v-hasPermission="['user:view']" @click="view(record)">详情</a>
        <a-badge v-hasNoPermission="['user:update','user:view']" status="warning" text="无权限"/>
      </template>
    </a-table>
    <!-- 用户信息查看 -->
    <user-info
      :userInfoData="userInfo.data"
      :userInfoVisiable="userInfo.visiable"
      @close="handleUserInfoClose">
    </user-info>
    <!-- 新增用户 -->
    <user-add
      @close="handleUserAddClose"
      @success="handleUserAddSuccess"
      :userAddVisiable="userAdd.visiable">
    </user-add>
    <!-- 修改用户 -->
    <user-edit
      ref="userEdit"
      @close="handleUserEditClose"
      @success="handleUserEditSuccess"
      :userEditVisiable="userEdit.visiable">
    </user-edit>
  </a-card>
</template>

<script>
import UserInfo from './UserInfo'
import DeptInputTree from '../dept/DeptInputTree'
import RangeDate from '@/components/datetime/RangeDate'
import UserAdd from './UserAdd'
import UserEdit from './UserEdit'

export default {
  name: 'User',
  components: {UserInfo, UserAdd, UserEdit, DeptInputTree, RangeDate},
  data () {
    return {
      advanced: false,
      userInfo: {
        visiable: false,
        data: {}
      },
      userAdd: {
        visiable: false
      },
      userEdit: {
        visiable: false
      },
      queryParams: {},
      filteredInfo: null,
      sortedInfo: null,
      paginationInfo: null,
      dataSource: [],
      selectedRowKeys: [],
      loading: false,
      pagination: {
        pageSizeOptions: ['10', '20', '30', '40', '100'],
        defaultCurrent: 1,
        defaultPageSize: 10,
        showQuickJumper: true,
        showSizeChanger: true,
        showTotal: (total, range) => `显示 ${range[0]} ~ ${range[1]} 条记录，共 ${total} 条记录`
      }
    }
  },
  computed: {
    columns () {
      let { sortedInfo, filteredInfo } = this
      sortedInfo = sortedInfo || {}
      filteredInfo = filteredInfo || {}
      return [{
        title: '员工账号',
        dataIndex: 'username',
        sorter: true,
        sortOrder: sortedInfo.columnKey === 'username' && sortedInfo.order
      }, {
        title: '手机号',
        dataIndex: 'mobile',
        customRender: (text) => text || '- -'
      }, {
        title: '所属部门',
        dataIndex: 'deptName',
        customRender: (text) => text || '- -'
      }, {
        title: '状态',
        dataIndex: 'status',
        scopedSlots: { customRender: 'status' },
        filters: [
          { text: '启用', value: '1' },
          { text: '禁用', value: '0' }
        ],
        filterMultiple: false,
        filteredValue: filteredInfo.status || null,
        onFilter: (value, record) => (record.status || '') === value
      }, {
        title: '最后操作时间',
        dataIndex: 'modifyTime',
        customRender: (text, row) => text || row.createTime || '- -'
      }, {
        title: '操作',
        dataIndex: 'operation',
        width: 140,
        scopedSlots: { customRender: 'operation' }
      }]
    }
  },
  mounted () {
    this.fetch()
  },
  methods: {
    onSelectChange (selectedRowKeys) {
      this.selectedRowKeys = selectedRowKeys
    },
    toggleAdvanced () {
      this.advanced = !this.advanced
      if (!this.advanced) {
        this.queryParams.createTimeFrom = ''
        this.queryParams.createTimeTo = ''
      }
    },
    view (record) {
      this.userInfo.data = record
      this.userInfo.visiable = true
    },
    add () {
      this.userAdd.visiable = true
    },
    handleUserAddClose () {
      this.userAdd.visiable = false
    },
    handleUserAddSuccess () {
      this.userAdd.visiable = false
      this.$message.success('新增用户成功，初始密码为1234qwer')
      this.search()
    },
    edit (record) {
      this.$refs.userEdit.setFormValues(record)
      this.userEdit.visiable = true
    },
    handleUserEditClose () {
      this.userEdit.visiable = false
    },
    handleUserEditSuccess () {
      this.userEdit.visiable = false
      this.$message.success('修改用户成功')
      this.search()
    },
    handleUserInfoClose () {
      this.userInfo.visiable = false
    },
    handleDeptChange (value) {
      this.queryParams.deptId = value || ''
    },
    handleDateChange (value) {
      if (value) {
        this.queryParams.createTimeFrom = value[0]
        this.queryParams.createTimeTo = value[1]
      }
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
          let userIds = []
          for (let key of that.selectedRowKeys) {
            userIds.push(that.dataSource[key].userId)
          }
          that.$delete('user/' + userIds.join(',')).then(() => {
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
    resetPassword () {
      if (!this.selectedRowKeys.length) {
        this.$message.warning('请选择需要重置密码的用户')
        return
      }
      let that = this
      this.$confirm({
        title: '确定重置选中用户密码?',
        content: '当您点击确定按钮后，这些用户的密码将会重置为1234qwer',
        centered: true,
        onOk () {
          let usernames = []
          for (let key of that.selectedRowKeys) {
            usernames.push(that.dataSource[key].username)
          }
          that.$put('user/password/reset', {
            usernames: usernames.join(',')
          }).then(() => {
            that.$message.success('重置用户密码成功')
            that.selectedRowKeys = []
          })
        },
        onCancel () {
          that.selectedRowKeys = []
        }
      })
    },
    exportExcel () {
      let {sortedInfo, filteredInfo} = this
      let sortField, sortOrder
      // 获取当前列的排序和列的过滤规则
      if (sortedInfo) {
        sortField = sortedInfo.field
        sortOrder = sortedInfo.order
      }
      this.$export('user/excel', {
        sortField: sortField,
        sortOrder: sortOrder,
        ...this.queryParams,
        ...filteredInfo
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
      // 清空小组树选择
      this.$refs.deptTree.reset()
      // 清空时间选择
      if (this.advanced) {
        this.$refs.createTime.reset()
      }
      this.fetch()
    },
    handleTableChange (pagination, filters, sorter) {
      // 将这三个参数赋值给Vue data，用于后续使用
      this.paginationInfo = pagination
      this.filteredInfo = filters
      this.sortedInfo = sorter

      this.userInfo.visiable = false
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
        params.pageSize = this.paginationInfo.pageSize
        params.pageNum = this.paginationInfo.current
      } else {
        // 如果分页信息为空，则设置为默认值
        params.pageSize = this.pagination.defaultPageSize
        params.pageNum = this.pagination.defaultCurrent
      }
      this.$get('user', {
        ...params
      }).then((r) => {
        let data = r.data
        const pagination = { ...this.pagination }
        pagination.total = data.total
        this.dataSource = data.rows
        this.pagination = pagination
        // 数据加载完毕，关闭loading
        this.loading = false
      })
    }
  }
}
</script>
<style lang="less" scoped>
@import "../../../../static/less/Common";

.staff-page {
  .search-bar {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    padding: 4px 0 16px;
    border-bottom: 1px solid #f0f0f0;
    margin-bottom: 16px;
  }

  .search-item {
    display: flex;
    align-items: center;
    margin-right: 28px;
    margin-bottom: 8px;

    .search-label {
      color: rgba(0, 0, 0, .65);
      margin-right: 10px;
      white-space: nowrap;
    }

    .ant-input {
      width: 180px;
    }

    .dept-input-tree,
    .ant-select {
      width: 180px;
    }
  }

  .search-actions {
    margin-left: auto;
    margin-bottom: 8px;
  }

  .toolbar {
    display: flex;
    align-items: center;
    margin-bottom: 16px;

    .total-tag {
      margin-left: 16px;
      border-radius: 12px;
    }

    .toolbar-right {
      margin-left: auto;
      font-size: 13px;
    }
  }
}
</style>
