	import {
		createRouter,
		createWebHashHistory
	} from 'vue-router'
	import mangbananzhuang from '@/views/mangbananzhuang/list'
	import aboutus from '@/views/aboutus/list'
	import mangbanchaichu from '@/views/mangbanchaichu/list'
	import xinwenzixun from '@/views/xinwenzixun/list'
	import yonghu from '@/views/yonghu/list'
	import mangbanxunjian from '@/views/mangbanxunjian/list'
	import config from '@/views/config/list'
	import users from '@/views/users/list'
	import mangbanshenqing from '@/views/mangbanshenqing/list'

export const routes = [{
		path: '/login',
		name: 'login',
		component: () => import('../views/login.vue')
	},{
		path: '/',
		name: '首页',
		component: () => import('../views/index'),
		children: [{
			path: '/',
			name: '首页',
			component: () => import('../views/HomeView.vue'),
			meta: {
				affix: true
			}
		}, {
			path: '/updatepassword',
			name: '修改密码',
			component: () => import('../views/updatepassword.vue')
		}
		
		,{
			path: '/mangbananzhuang',
			name: '盲板安装',
			component: mangbananzhuang
		}
		,{
			path: '/aboutus',
			name: '发展历程',
			component: aboutus
		}
		,{
			path: '/mangbanchaichu',
			name: '盲板拆除',
			component: mangbanchaichu
		}
		,{
			path: '/xinwenzixun',
			name: '新闻资讯',
			component: xinwenzixun
		}
		,{
			path: '/yonghu',
			name: '用户',
			component: yonghu
		}
		,{
			path: '/mangbanxunjian',
			name: '盲板巡检',
			component: mangbanxunjian
		}
		,{
			path: '/config',
			name: '轮播图',
			component: config
		}
		,{
			path: '/users',
			name: '管理员',
			component: users
		}
		,{
			path: '/mangbanshenqing',
			name: '盲板申请',
			component: mangbanshenqing
		}
		]
	},
]

const router = createRouter({
	history: createWebHashHistory(process.env.BASE_URL),
	routes
})

export default router
