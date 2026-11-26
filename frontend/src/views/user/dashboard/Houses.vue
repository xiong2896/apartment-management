<template>
  <div class="dashboard-page">
    <div class="page-header">
      <div class="header-left">
        <div class="header-title">房屋看板</div>
        <div class="header-desc">点击卡片上的「报修」即可在线提交维修申请，完工后在「我要报修」里查看进度并支付</div>
      </div>
      <div class="header-stat">
        <span class="stat-num">{{ housesList.length }}</span>
        <span class="stat-label">名下房屋</span>
      </div>
    </div>

    <a-row :gutter="24" class="card-list">
      <a-col v-if="housesList.length === 0" :span="24">
        <a-empty description="你还没有绑定房屋，请联系物业登记"/>
      </a-col>
      <a-col :xl="8" :lg="12" :md="12" :sm="24" v-for="(item, index) in housesList" :key="index">
        <a-card hoverable :bordered="false" class="house-card">
          <div slot="cover" class="house-cover">
            <img
              v-if="item.images"
              style="width: 100%;height: 100%;object-fit: cover"
              :src="'http://127.0.0.1:9527/imagesWeb/' + item.images.split(',')[0]"
            />
            <div v-else class="house-cover-empty">
              <a-icon type="home" style="font-size: 42px"/>
              <div style="margin-top: 10px;font-size: 13px">{{ item.buildName || '暂无房屋图片' }}</div>
            </div>
          </div>
          <a-card-meta :title="item.buildName + ' · ' + item.number" :description="item.address"></a-card-meta>
          <div class="house-meta">
            <span><a-icon type="block"/> {{ item.rooms }} 居</span>
            <span><a-icon type="area-chart"/> {{ item.surfaceArea }} ㎡</span>
            <span><a-icon type="build"/> {{ item.floor }} 层</span>
          </div>
          <div class="house-tags">
            <a-tag v-if="item.repairStatus == 0" color="orange">待派单</a-tag>
            <a-tag v-if="item.repairStatus == 1" color="blue">已派单</a-tag>
            <a-tag v-if="item.repairStatus == 3" color="purple">维修中</a-tag>
            <a-tag v-if="item.repairStatus === null || item.repairStatus == null" color="green">可报修</a-tag>
          </div>
          <template slot="actions" class="ant-card-actions">
            <span v-if="item.repairStatus === null" @click="add(item)">
              <a-icon type="tool" style="margin-right: 6px"/>报修
            </span>
            <span v-else @click="edit(item)">
              <a-icon type="edit" style="margin-right: 6px"/>修改
            </span>
            <span @click="view(item)">
              <a-icon type="eye" style="margin-right: 6px"/>详情
            </span>
          </template>
        </a-card>
      </a-col>
    </a-row>
    <houses-view
      @close="handleHousesViewClose"
      :housesShow="housesView.visiable"
      :housesData="housesView.data">
    </houses-view>
    <repair-add
      v-if="repairAdd.visiable"
      @close="handleRepairAddClose"
      @success="handleRepairAddSuccess"
      :housesData="repairAdd.data"
      :repairAddVisiable="repairAdd.visiable">
    </repair-add>
    <repair-edit
      ref="repairEdit"
      @close="handleRepairEditClose"
      @success="handleRepairEditSuccess"
      :housesData="repairEdit.data"
      :repairEditVisiable="repairEdit.visiable">
    </repair-edit>
  </div>
</template>

<script>
import {mapState} from 'vuex'
import HousesView from '../../manage/houses/HousesView'
import RepairAdd from '../../manage/repair/RepairAdd'
import RepairEdit from './RepairEdit'
export default {
  name: 'Houses',
  components: {HousesView, RepairAdd, RepairEdit},
  data () {
    return {
      loading: false,
      housesList: [],
      repairAdd: {
        visiable: false,
        data: null
      },
      housesView: {
        visiable: false,
        data: null
      },
      repairEdit: {
        visiable: false,
        data: null
      }
    }
  },
  computed: {
    ...mapState({
      currentUser: state => state.account.user
    })
  },
  mounted () {
    this.housesInfoByOwnerId()
  },
  methods: {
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
      this.housesInfoByOwnerId()
    },
    add (row) {
      this.repairAdd.data = row
      this.repairAdd.visiable = true
    },
    handleRepairAddClose () {
      this.repairAdd.visiable = false
    },
    handleRepairAddSuccess () {
      this.repairAdd.visiable = false
      this.$message.success('新增成功')
      this.housesInfoByOwnerId()
    },
    view (row) {
      this.housesView.data = row
      this.housesView.visiable = true
    },
    handleHousesViewClose () {
      this.housesView.visiable = false
    },
    housesInfoByOwnerId () {
      this.$get('/cos/houses-info/housesListByOwnerId', { userId: this.currentUser.userId }).then((r) => {
        this.housesList = r.data.data
      })
    }
  }
}
</script>

<style scoped>
.dashboard-page {
  padding: 24px 4px 24px;
  min-height: 600px;
}

.page-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  background: linear-gradient(135deg, #1890ff 0%, #36cfc9 100%);
  border-radius: 8px;
  padding: 22px 28px;
  color: #fff;
  margin-bottom: 24px;
  box-shadow: 0 2px 10px rgba(24, 144, 255, .25);

  .header-title {
    font-size: 20px;
    font-weight: 600;
    letter-spacing: 1px;
  }

  .header-desc {
    margin-top: 8px;
    font-size: 13px;
    opacity: .85;
  }

  .header-stat {
    text-align: center;
    background: rgba(255, 255, 255, .2);
    border-radius: 8px;
    padding: 10px 22px;

    .stat-num {
      font-size: 26px;
      font-weight: 600;
      display: block;
    }

    .stat-label {
      font-size: 12px;
      opacity: .85;
    }
  }
}

.card-list {
  min-height: 300px;
}

.house-card {
  border-radius: 8px;
  overflow: hidden;
  margin-bottom: 12px;

  /deep/ .ant-card-body {
    padding: 18px 20px 14px;
  }

  .house-meta {
    margin-top: 12px;
    display: flex;
    justify-content: space-between;
    color: rgba(0, 0, 0, .45);
    font-size: 13px;

    .anticon {
      margin-right: 5px;
    }
  }

  .house-tags {
    margin-top: 12px;
    min-height: 22px;
  }
}

.house-cover {
  height: 180px;
  width: 100%;
  overflow: hidden;
  background: #f0f2f5;
}

.house-cover-empty {
  height: 100%;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  color: #bfbfbf;
  background: linear-gradient(135deg, #e6f4ff 0%, #f0f5ff 100%);
}
</style>
