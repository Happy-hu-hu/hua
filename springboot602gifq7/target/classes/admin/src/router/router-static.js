	import Vue from 'vue';
//配置路由
	import VueRouter from 'vue-router'
	Vue.use(VueRouter);
//1.创建组件
	import Index from '@/views/index'
	import Home from '@/views/home'
	import Login from '@/views/login'
	import NotFound from '@/views/404'
	import UpdatePassword from '@/views/update-password'
	import pay from '@/views/pay'
	import register from '@/views/register'
	import center from '@/views/center'
	import yonghu from '@/views/modules/yonghu/list'
	import xianhualeixing from '@/views/modules/xianhualeixing/list'
	import xianhuashangpin from '@/views/modules/xianhuashangpin/list'
	import orders from '@/views/modules/orders/list'
	import peisonganpai from '@/views/modules/peisonganpai/list'
	import qianshouxinxi from '@/views/modules/qianshouxinxi/list'
	import news from '@/views/modules/news/list'
	import chat from '@/views/modules/chat/list'
	import syslog from '@/views/modules/syslog/list'
	import cart from '@/views/modules/cart/list'
	import address from '@/views/modules/address/list'
	import chargerecord from '@/views/modules/chargerecord/list'
	import users from '@/views/modules/users/list'
	import discussxianhuashangpin from '@/views/modules/discussxianhuashangpin/list'
import config from '@/views/modules/config/list'

//2.配置路由   注意：名字
export const routes = [{
	path: '/',
	name: '系统首页',
	component: Index,
	children: [{
		// 这里不设置值，是把main作为默认页面
		path: '/',
		name: '系统首页',
		component: Home,
		meta: {icon:'', title:'center', affix: true}
	}, {
		path: '/updatePassword',
		name: '修改密码',
		component: UpdatePassword,
		meta: {icon:'', title:'updatePassword'}
	}, {
		path: '/pay',
		name: '支付',
		component: pay,
		meta: {icon:'', title:'pay'}
	}, {
		path: '/center',
		name: '个人信息',
		component: center,
		meta: {icon:'', title:'center'}
	}
	,{
		path: '/yonghu',
		name: '用户',
		component: yonghu
	}
	,{
		path: '/xianhualeixing',
		name: '鲜花类型',
		component: xianhualeixing
	}
	,{
		path: '/xianhuashangpin',
		name: '鲜花商品',
		component: xianhuashangpin
	}
	,{
		path: '/orders/:status',
		name: '订单',
		component: orders
	}
	,{
		path: '/peisonganpai',
		name: '配送安排',
		component: peisonganpai
	}
	,{
		path: '/qianshouxinxi',
		name: '签收信息',
		component: qianshouxinxi
	}
	,{
		path: '/news',
		name: '平台公告',
		component: news
	}
	,{
		path: '/chat',
		name: '在线咨询',
		component: chat
	}
	,{
		path: '/syslog',
		name: '系统日志',
		component: syslog
	}
	,{
		path: '/cart',
		name: '购物车表',
		component: cart
	}
	,{
		path: '/address',
		name: '地址',
		component: address
	}
	,{
		path: '/chargerecord',
		name: '充值记录表',
		component: chargerecord
	}
	,{
		path: '/users',
		name: '管理员',
		component: users
	}
	,{
		path: '/discussxianhuashangpin',
		name: '鲜花商品评论',
		component: discussxianhuashangpin
	}
	,{
		path: '/config/:type',
		name: '配置管理',
		component: config
	}
	]
	},
	{
		path: '/login',
		name: 'login',
		component: Login,
		meta: {icon:'', title:'login'}
	},
	{
		path: '/register',
		name: 'register',
		component: register,
		meta: {icon:'', title:'register'}
	},
	{
		path: '*',
		component: NotFound
	}
]
//3.实例化VueRouter  注意：名字
const router = new VueRouter({
	mode: 'hash',
	/*hash模式改为history*/
	routes // （缩写）相当于 routes: routes
})
const originalPush = VueRouter.prototype.push
//修改原型对象中的push方法
VueRouter.prototype.push = function push(location) {
	return originalPush.call(this, location).catch(err => err)
}
export default router;
