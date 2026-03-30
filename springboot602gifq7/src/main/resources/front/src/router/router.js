import VueRouter from 'vue-router'
//引入组件
import Index from '../pages'
import Home from '../pages/home/home'
import Login from '../pages/login/login'
import Register from '../pages/register/register'
import Center from '../pages/center/center'
import Storeup from '../pages/storeup/list'
import AddrList from '../pages/shop-address/list'
import AddrAdd from '../pages/shop-address/addOrUpdate'
import Order from '../pages/shop-order/list'
import OrderConfirm from '../pages/shop-order/confirm'
import Cart from '../pages/shop-cart/list'
import payList from '../pages/pay'

import yonghuList from '../pages/yonghu/list'
import yonghuDetail from '../pages/yonghu/detail'
import yonghuAdd from '../pages/yonghu/add'
import xianhualeixingList from '../pages/xianhualeixing/list'
import xianhualeixingDetail from '../pages/xianhualeixing/detail'
import xianhualeixingAdd from '../pages/xianhualeixing/add'
import xianhuashangpinList from '../pages/xianhuashangpin/list'
import xianhuashangpinDetail from '../pages/xianhuashangpin/detail'
import xianhuashangpinAdd from '../pages/xianhuashangpin/add'
import peisonganpaiList from '../pages/peisonganpai/list'
import peisonganpaiDetail from '../pages/peisonganpai/detail'
import peisonganpaiAdd from '../pages/peisonganpai/add'
import qianshouxinxiList from '../pages/qianshouxinxi/list'
import qianshouxinxiDetail from '../pages/qianshouxinxi/detail'
import qianshouxinxiAdd from '../pages/qianshouxinxi/add'
import News from '../pages/news/news-list'
import NewsDetail from '../pages/news/news-detail'
import chargerecordList from '../pages/chargerecord/list'
import chargerecordDetail from '../pages/chargerecord/detail'
import chargerecordAdd from '../pages/chargerecord/add'
import discussxianhuashangpinList from '../pages/discussxianhuashangpin/list'
import discussxianhuashangpinDetail from '../pages/discussxianhuashangpin/detail'
import discussxianhuashangpinAdd from '../pages/discussxianhuashangpin/add'

const originalPush = VueRouter.prototype.push
VueRouter.prototype.push = function push(location) {
	return originalPush.call(this, location).catch(err => err)
}

//配置路由
export default new VueRouter({
	routes:[
		{
      path: '/',
      redirect: '/index/home'
    },
		{
			path: '/index',
			component: Index,
			children:[
				{
					path: 'home',
					component: Home
				},
				{
					path: 'center',
					component: Center,
				},
				{
					path: 'pay',
					component: payList,
				},
				{
					path: 'storeup',
					component: Storeup
				},
                {
                    path: 'shop-address/list',
                    component: AddrList
                },
                {
                    path: 'shop-address/addOrUpdate',
                    component: AddrAdd
                },
				{
					path: 'shop-order/order',
					component: Order
				},
				{
					path: 'cart',
					component: Cart
				},
				{
					path: 'shop-order/orderConfirm',
					component: OrderConfirm
				},
				{
					path: 'yonghu',
					component: yonghuList
				},
				{
					path: 'yonghuDetail',
					component: yonghuDetail
				},
				{
					path: 'yonghuAdd',
					component: yonghuAdd
				},
				{
					path: 'xianhualeixing',
					component: xianhualeixingList
				},
				{
					path: 'xianhualeixingDetail',
					component: xianhualeixingDetail
				},
				{
					path: 'xianhualeixingAdd',
					component: xianhualeixingAdd
				},
				{
					path: 'xianhuashangpin',
					component: xianhuashangpinList
				},
				{
					path: 'xianhuashangpinDetail',
					component: xianhuashangpinDetail
				},
				{
					path: 'xianhuashangpinAdd',
					component: xianhuashangpinAdd
				},
				{
					path: 'peisonganpai',
					component: peisonganpaiList
				},
				{
					path: 'peisonganpaiDetail',
					component: peisonganpaiDetail
				},
				{
					path: 'peisonganpaiAdd',
					component: peisonganpaiAdd
				},
				{
					path: 'qianshouxinxi',
					component: qianshouxinxiList
				},
				{
					path: 'qianshouxinxiDetail',
					component: qianshouxinxiDetail
				},
				{
					path: 'qianshouxinxiAdd',
					component: qianshouxinxiAdd
				},
				{
					path: 'news',
					component: News
				},
				{
					path: 'newsDetail',
					component: NewsDetail
				},
				{
					path: 'chargerecord',
					component: chargerecordList
				},
				{
					path: 'chargerecordDetail',
					component: chargerecordDetail
				},
				{
					path: 'chargerecordAdd',
					component: chargerecordAdd
				},
				{
					path: 'discussxianhuashangpin',
					component: discussxianhuashangpinList
				},
				{
					path: 'discussxianhuashangpinDetail',
					component: discussxianhuashangpinDetail
				},
				{
					path: 'discussxianhuashangpinAdd',
					component: discussxianhuashangpinAdd
				},
			]
		},
		{
			path: '/login',
			component: Login
		},
		{
			path: '/register',
			component: Register
		},
	]
})
