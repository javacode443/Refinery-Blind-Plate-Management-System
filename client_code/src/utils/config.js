const config = {
    get() {
        return {
            url : process.env.VUE_APP_BASE_API_URL + process.env.VUE_APP_BASE_API + '/',
            name: process.env.VUE_APP_BASE_API,
			menuList:[
				{
					name: '新闻资讯管理',
					icon: '${frontMenu.fontClass}',
					child:[
						{
							name:'新闻资讯',
							url:'/index/xinwenzixunList'
						},
					]
				},
			]
        }
    },
    getProjectName(){
        return {
            projectName: "某炼油厂盲板管理系统"
        } 
    }
}
export default config
