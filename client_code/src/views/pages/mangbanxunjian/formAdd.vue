
<template>
	<div class="app-contain" :style='{"minHeight":"100vh","padding":"0","margin":"20px auto 60px","borderRadius":"0px","background":"#fff","width":"64%","position":"relative","height":"100%"}'>
		<div class="bread_view">
			<el-breadcrumb separator="/" class="breadcrumb">
				<el-breadcrumb-item class="first_breadcrumb" :to="{ path: '/' }">首页</el-breadcrumb-item>
				<el-breadcrumb-item class="second_breadcrumb" v-for="(item,index) in breadList" :key="index">{{item.name}}</el-breadcrumb-item>
			</el-breadcrumb>
		</div>
		<el-form ref="formRef" :model="form" class="add_form" label-width="120px" :rules="rules">
			<el-row>
				<el-col :span="12">
					<el-form-item label="盲板编号" prop="mangbanbianhao">
						<el-input class="list_inp" v-model="form.mangbanbianhao" placeholder="盲板编号"
							 type="text" 							:readonly="!isAdd||disabledForm.mangbanbianhao?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="12">
					<el-form-item label="盲板类型" prop="mangbanleixing">
						<el-input class="list_inp" v-model="form.mangbanleixing" placeholder="盲板类型"
							 type="text" 							:readonly="!isAdd||disabledForm.mangbanleixing?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="12">
					<el-form-item label="盲板位置" prop="mangbanweizhi">
						<el-input class="list_inp" v-model="form.mangbanweizhi" placeholder="盲板位置"
							 type="text" 							:readonly="!isAdd||disabledForm.mangbanweizhi?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="12">
					<el-form-item label="巡检区域" prop="xunjianquyu">
						<el-input class="list_inp" v-model="form.xunjianquyu" placeholder="巡检区域"
							 type="text" 							:readonly="!isAdd||disabledForm.xunjianquyu?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="12">
					<el-form-item label="盲板状态" prop="mangbanzhuangtai">
						<el-select
							class="list_sel"
							:disabled="!isAdd||disabledForm.mangbanzhuangtai?true:false"
							v-model="form.mangbanzhuangtai" 
							placeholder="请选择盲板状态"
							style="width:100%;"
							>
							<el-option v-for="(item,index) in mangbanzhuangtaiLists" :label="item"
								:value="item"
								>
							</el-option>
						</el-select>
					</el-form-item>
				</el-col>
				<el-col :span="12">
					<el-form-item label="紧固情况" prop="jinguqingkuang">
						<el-input class="list_inp" v-model="form.jinguqingkuang" placeholder="紧固情况"
							 type="text" 							:readonly="!isAdd||disabledForm.jinguqingkuang?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="12">
					<el-form-item label="巡检时间" prop="xunjianshijian">
						<el-date-picker
							class="list_date"
							v-model="form.xunjianshijian"
							format="YYYY-MM-DD HH:mm:ss"
							value-format="YYYY-MM-DD HH:mm:ss"
							type="datetime"
							style="width:100%;"
							:readonly="!isAdd||disabledForm.xunjianshijian?true:false"
							placeholder="请选择巡检时间" />
					</el-form-item>
				</el-col>
				<el-col :span="12">
					<el-form-item label="泄露检查" prop="xielujiancha">
						<el-input class="list_inp" v-model="form.xielujiancha" placeholder="泄露检查"
							 type="text" 							:readonly="!isAdd||disabledForm.xielujiancha?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="12">
					<el-form-item label="周边环境" prop="zhoubianhuanjing">
						<el-input class="list_inp" v-model="form.zhoubianhuanjing" placeholder="周边环境"
							 type="text" 							:readonly="!isAdd||disabledForm.zhoubianhuanjing?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="12">
					<el-form-item label="整改措施" prop="zhenggaicuoshi">
						<el-input class="list_inp" v-model="form.zhenggaicuoshi" placeholder="整改措施"
							 type="text" 							:readonly="!isAdd||disabledForm.zhenggaicuoshi?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="12">
					<el-form-item label="复查时间" prop="fuchashijian">
						<el-date-picker
							class="list_date"
							v-model="form.fuchashijian"
							format="YYYY-MM-DD HH:mm:ss"
							value-format="YYYY-MM-DD HH:mm:ss"
							type="datetime"
							style="width:100%;"
							:readonly="!isAdd||disabledForm.fuchashijian?true:false"
							placeholder="请选择复查时间" />
					</el-form-item>
				</el-col>
				<el-col :span="12">
					<el-form-item label="巡检人账号" prop="xunjianrenzhanghao">
						<el-input class="list_inp" v-model="form.xunjianrenzhanghao" placeholder="巡检人账号"
							 type="text" 							:readonly="!isAdd||disabledForm.xunjianrenzhanghao?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="12">
					<el-form-item label="巡检人姓名" prop="xunjianrenxingming">
						<el-input class="list_inp" v-model="form.xunjianrenxingming" placeholder="巡检人姓名"
							 type="text" 							:readonly="!isAdd||disabledForm.xunjianrenxingming?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="12">
					<el-form-item label="图片" prop="tupian">
						<uploads
							:disabled="!isAdd||disabledForm.tupian?true:false"
							action="file/upload" 
							tip="请上传图片" 
							:limit="3" 
							style="width: 100%;text-align: left;"
							:fileUrls="form.tupian?form.tupian:''" 
							@change="tupianUploadSuccess">
						</uploads>
					</el-form-item>
				</el-col>
				<el-col :span="12">
					<el-form-item label="问题记录" prop="wentijilu">
						<el-input v-model="form.wentijilu" placeholder="问题记录" type="textarea"
						:readonly="!isAdd||disabledForm.wentijilu?true:false"
						/>
					</el-form-item>
				</el-col>
			</el-row>
			<div class="formModel_btn_box">
				<el-button class="formModel_cancel" @click="backClick">取消</el-button>
				<el-button class="formModel_confirm" @click="save"
					type="success"
					>
					保存
				</el-button>
			</div>
		</el-form>
	</div>
</template>
<script setup>
	import {
		ref,
		getCurrentInstance,
		watch,
		onUnmounted,
		onMounted,
		nextTick,
		computed
	} from 'vue';
	import {
		useRoute,
		useRouter
	} from 'vue-router';
	const context = getCurrentInstance()?.appContext.config.globalProperties;
	const route = useRoute()
	const router = useRouter()
	//基础信息
	const tableName = 'mangbanxunjian'
	const formName = '盲板巡检'
	//基础信息
	const breadList = ref([{
		name: formName
	}])
	//获取唯一标识
	const getUUID =()=> {
      return new Date().getTime();
    }
	//form表单
	const form = ref({
		mangbanbianhao: '',
		mangbanleixing: '',
		mangbanweizhi: '',
		xunjianquyu: '',
		mangbanzhuangtai: '',
		jinguqingkuang: '',
		xunjianshijian: '',
		xielujiancha: '',
		zhoubianhuanjing: '',
		wentijilu: '',
		zhenggaicuoshi: '',
		fuchashijian: '',
		xunjianrenzhanghao: '',
		xunjianrenxingming: '',
		tupian: '',
	})
	const formRef = ref(null)
	const id = ref(0)
	const type = ref('')
	const disabledForm = ref({
		mangbanbianhao : false,
		mangbanleixing : false,
		mangbanweizhi : false,
		xunjianquyu : false,
		mangbanzhuangtai : false,
		jinguqingkuang : false,
		xunjianshijian : false,
		xielujiancha : false,
		zhoubianhuanjing : false,
		wentijilu : false,
		zhenggaicuoshi : false,
		fuchashijian : false,
		xunjianrenzhanghao : false,
		xunjianrenxingming : false,
		tupian : false,
	})
	const isAdd = ref(false)
	//表单验证
	//匹配整数
	const validateIntNumber = (rule, value, callback) => {
		if (!value) {
			callback();
		} else if (!context?.$toolUtil.isIntNumer(value)) {
			callback(new Error("请输入整数"));
		} else {
			callback();
		}
	}
	//匹配数字
	const validateNumber = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.isNumber(value)) {
			callback(new Error("请输入数字"));
		} else {
			callback();
		}
	}
	//匹配手机号码
	const validateMobile = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.isMobile(value)) {
			callback(new Error("请输入正确的手机号码"));
		} else {
			callback();
		}
	}
	//匹配电话号码
	const validatePhone = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.isPhone(value)) {
			callback(new Error("请输入正确的电话号码"));
		} else {
			callback();
		}
	}
	//匹配邮箱
	const validateEmail = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.isEmail(value)) {
			callback(new Error("请输入正确的邮箱地址"));
		} else {
			callback();
		}
	}
	//匹配身份证
	const validateIdCard = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.checkIdCard(value)) {
			callback(new Error("请输入正确的身份证号码"));
		} else {
			callback();
		}
	}
	//匹配网站地址
	const validateUrl = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.isURL(value)) {
			callback(new Error("请输入正确的URL地址"));
		} else {
			callback();
		}
	}
	const rules = ref({
		mangbanbianhao: [
		],
		mangbanleixing: [
		],
		mangbanweizhi: [
		],
		xunjianquyu: [
		],
		mangbanzhuangtai: [
		],
		jinguqingkuang: [
		],
		xunjianshijian: [
		],
		xielujiancha: [
		],
		zhoubianhuanjing: [
		],
		wentijilu: [
		],
		zhenggaicuoshi: [
		],
		fuchashijian: [
		],
		xunjianrenzhanghao: [
		],
		xunjianrenxingming: [
		],
		tupian: [
		],
	})
	//盲板状态列表
	const mangbanzhuangtaiLists = ref([])
	//图片上传回调
	const tupianUploadSuccess=(e)=>{
		form.value.tupian = e
	}
	//methods

	//methods
	//获取info
	const getInfo = ()=>{
		context?.$http({
			url: `${tableName}/info/${id.value}`,
			method: 'get'
		}).then(res => {
			let reg=new RegExp('../../../file','g')
			form.value = res.data.data
		})
	}
	const crossRow = ref('')
	const crossTable = ref('')
	const crossTips = ref('')
	const crossColumnName = ref('')
	const crossColumnValue = ref('')
	//初始化
	const init = (formId=null,formType='add',formNames='',row=null,table=null,statusColumnName=null,tips=null,statusColumnValue=null) => {
		if(formId){
			id.value = formId
			type.value = formType
		}
		if(formType == 'add'){
			isAdd.value = true
		}else if(formType == 'info'){
			isAdd.value = false
			getInfo()
		}else if(formType == 'edit'){
			isAdd.value = true
			getInfo()
		}
		else if(formType == 'cross'){
			isAdd.value = true
			// getInfo()
			for(let x in row){
				if(x=='mangbanbianhao'){
					form.value.mangbanbianhao = row[x];
					disabledForm.value.mangbanbianhao = true;
					continue;
				}
				if(x=='mangbanleixing'){
					form.value.mangbanleixing = row[x];
					disabledForm.value.mangbanleixing = true;
					continue;
				}
				if(x=='mangbanweizhi'){
					form.value.mangbanweizhi = row[x];
					disabledForm.value.mangbanweizhi = true;
					continue;
				}
				if(x=='xunjianquyu'){
					form.value.xunjianquyu = row[x];
					disabledForm.value.xunjianquyu = true;
					continue;
				}
				if(x=='mangbanzhuangtai'){
					form.value.mangbanzhuangtai = row[x];
					disabledForm.value.mangbanzhuangtai = true;
					continue;
				}
				if(x=='jinguqingkuang'){
					form.value.jinguqingkuang = row[x];
					disabledForm.value.jinguqingkuang = true;
					continue;
				}
				if(x=='xunjianshijian'){
					form.value.xunjianshijian = row[x];
					disabledForm.value.xunjianshijian = true;
					continue;
				}
				if(x=='xielujiancha'){
					form.value.xielujiancha = row[x];
					disabledForm.value.xielujiancha = true;
					continue;
				}
				if(x=='zhoubianhuanjing'){
					form.value.zhoubianhuanjing = row[x];
					disabledForm.value.zhoubianhuanjing = true;
					continue;
				}
				if(x=='wentijilu'){
					form.value.wentijilu = row[x];
					disabledForm.value.wentijilu = true;
					continue;
				}
				if(x=='zhenggaicuoshi'){
					form.value.zhenggaicuoshi = row[x];
					disabledForm.value.zhenggaicuoshi = true;
					continue;
				}
				if(x=='fuchashijian'){
					form.value.fuchashijian = row[x];
					disabledForm.value.fuchashijian = true;
					continue;
				}
				if(x=='xunjianrenzhanghao'){
					form.value.xunjianrenzhanghao = row[x];
					disabledForm.value.xunjianrenzhanghao = true;
					continue;
				}
				if(x=='xunjianrenxingming'){
					form.value.xunjianrenxingming = row[x];
					disabledForm.value.xunjianrenxingming = true;
					continue;
				}
				if(x=='tupian'){
					form.value.tupian = row[x];
					disabledForm.value.tupian = true;
					continue;
				}
			}
			if(row){
				crossRow.value = row
			}
			if(table){
				crossTable.value = table
			}
			if(tips){
				crossTips.value = tips
			}
			if(statusColumnName){
				crossColumnName.value = statusColumnName
			}
			if(statusColumnValue){
				crossColumnValue.value = statusColumnValue
			}
		}
		context?.$http({
			url: `${context?.$toolUtil.storageGet('frontSessionTable')}/session`,
			method: 'get'
		}).then(res => {
			var json = res.data.data
			if(json.hasOwnProperty('yonghuzhanghao') && context?.$toolUtil.storageGet("frontRole")!="管理员"){
				form.value.xunjianrenzhanghao = json.yonghuzhanghao
				disabledForm.value.xunjianrenzhanghao = true;
			}
			if(json.hasOwnProperty('yonghuxingming') && context?.$toolUtil.storageGet("frontRole")!="管理员"){
				form.value.xunjianrenxingming = json.yonghuxingming
				disabledForm.value.xunjianrenxingming = true;
			}
		})
		mangbanzhuangtaiLists.value = "正常,异常".split(',')
	}
	//初始化
	//取消
	const backClick = () => {
		history.back()
	}
	//提交
	const save=()=>{
		if(form.value.tupian!=null) {
			form.value.tupian = form.value.tupian.replace(new RegExp(context?.$config.url,"g"),"");
		}
		var table = crossTable.value
		var objcross = JSON.parse(JSON.stringify(crossRow.value))
		let crossUserId = ''
		let crossRefId = ''
		let crossOptNum = ''
		if(type.value == 'cross'){
			if(crossColumnName.value!=''){
				if(!crossColumnName.value.startsWith('[')){
					for(let o in objcross){
						if(o == crossColumnName.value){
							objcross[o] = crossColumnValue.value
						}
					}
					//修改跨表数据
					changeCrossData(objcross)
				}else{
					crossUserId = context?.$toolUtil.storageGet('userid')
					crossRefId = objcross['id']
					crossOptNum = crossColumnName.value.replace(/\[/,"").replace(/\]/,"")
				}
			}
		}
		formRef.value.validate((valid)=>{
			if(valid){
				if(crossUserId&&crossRefId){
					form.value.crossuserid = crossUserId
					form.value.crossrefid = crossRefId
					let params = {
						page: 1,
						limit: 1000, 
						crossuserid:form.value.crossuserid,
						crossrefid:form.value.crossrefid,
					}
					context?.$http({
						url: `${tableName}/page`,
						method: 'get', 
						params: params 
					}).then(res=>{
						if(res.data.data.total>=crossOptNum){
							context?.$toolUtil.message(`${crossTips.value}`,'error')
							return false
						}else{
							context?.$http({
								url: `${tableName}/${!form.value.id ? "save" : "update"}`,
								method: 'post', 
								data: form.value 
							}).then(res=>{
								context?.$toolUtil.message(`操作成功`,'success',()=>{
									history.back()
								})
							})
						}
					})
				}else{
					context?.$http({
						url: `${tableName}/${!form.value.id ? "save" : "update"}`,
						method: 'post', 
						data: form.value 
					}).then(res=>{
						context?.$toolUtil.message(`操作成功`,'success',()=>{
							history.back()
						})
					})
				}
			}
		})
	}
	//修改跨表数据
	const changeCrossData=(row)=>{
		context?.$http({
			url: `${crossTable.value}/update`,
			method: 'post',
			data: row
		}).then(res=>{})
	}
	onMounted(()=>{
		type.value = route.query.type?route.query.type:'add'
		let row = null
		let table = null
		let statusColumnName = null
		let tips = null
		let statusColumnValue = null
		if(type.value == 'cross'){
			row = context?.$toolUtil.storageGet('crossObj')?JSON.parse(context?.$toolUtil.storageGet('crossObj')):{}
			table = context?.$toolUtil.storageGet('crossTable')
			statusColumnName = context?.$toolUtil.storageGet('crossStatusColumnName')
			tips = context?.$toolUtil.storageGet('crossTips')
			statusColumnValue = context?.$toolUtil.storageGet('crossStatusColumnValue')
		}
		init(route.query.id?route.query.id:null, type.value,'', row, table, statusColumnName, tips, statusColumnValue)
	})
	
</script>
<style lang="scss" scoped>
	// 面包屑盒子
	.bread_view {
		border-radius: 0px;
		padding: 12px 20px;
		margin: 0px auto;
		background: none;
		width: 100%;
		border-color: #eee;
		border-width: 0 0 0px;
		position: relative;
		border-style: solid;
		:deep(.breadcrumb) {
			font-size: 14px;
			line-height: 1;
			.el-breadcrumb__separator {
				margin: 0 9px;
				color: #999;
				font-weight: 500;
			}
			.first_breadcrumb {
				.el-breadcrumb__inner {
					color: #333;
					display: inline-block;
				}
			}
			.second_breadcrumb {
				.el-breadcrumb__inner {
					color: #999;
					display: inline-block;
				}
			}
		}
	}
	// 表单
	.add_form{
		border: 0px solid #2da065;
		border-radius: 0px;
		padding: 30px 7%;
		background: none;
		// form item
		:deep(.el-form-item) {
			border: 0px solid #eee;
			padding: 6px 0;
			margin: 0 0 20px 0;
			background: none;
			display: flex;
			//label
			.el-form-item__label {
			 background: none;
			 display: block;
			 width: auto;
			 min-width: 150px;
			 text-align: right;
			}
			// 内容盒子
			.el-form-item__content {
				display: flex;
				width: calc(100% - 150px);
				justify-content: flex-start;
				align-items: center;
				flex-wrap: wrap;
				// 输入框
				.list_inp {
					padding: 0 10px;
					background: none;
					width: auto;
					border-color: #ccc;
					border-width: 1px;
					line-height: 36px;
					box-sizing: border-box;
					border-style: solid;
					min-width: 100%;
					height: 36px;
					//去掉默认样式
					.el-input__wrapper{
						border: none;
						box-shadow: none;
						background: none;
						border-radius: 0;
						height: 100%;
						padding: 0;
					}
					.is-focus {
						box-shadow: none !important;
					}
				}
				//日期选择器
				.list_date {
					border-radius: 0px;
					background: none;
					width: auto;
					border-color: #ccc;
					border-width: 1px;
					line-height: 36px;
					box-sizing: border-box;
					border-style: solid;
					min-width: 100%;
					//去掉默认样式
					.el-input__wrapper{
						border: none;
						box-shadow: none;
						background: none;
						border-radius: 0;
						height: 100%;
					}
				}
				// 下拉框
				.list_sel {
					border-radius: 0px;
					padding: 0 10px;
					background: none;
					width: auto;
					border-color: #ccc;
					border-width: 1px;
					line-height: 36px;
					box-sizing: border-box;
					border-style: solid;
					min-width: 100%;
					//去掉默认样式
					.select-trigger{
						height: 100%;
						.el-input{
							height: 100%;
							.el-input__wrapper{
								border: none;
								box-shadow: none;
								background: none;
								border-radius: 0;
								height: 100%;
								padding: 0;
							}
							.is-focus {
								box-shadow: none !important;
							}
						}
					}
				}
				// 长文本
				.el-textarea__inner {
					border: 1px solid #ccc;
					border-radius: 0px;
					padding: 12px;
					color: #666;
					background: none;
					width: 100%;
					font-size: 14px;
					min-height: 120px;
				}
				//图片上传样式
				.el-upload-list  {
					//提示语
					.el-upload__tip {
						margin: 7px 0 0;
						color: #999;
						display: flex;
						font-size: 14px;
						justify-content: flex-start;
						align-items: center;
					}
					//外部盒子
					.el-upload--picture-card {
						border: 1px solid #ccc;
						cursor: pointer;
						border-radius: 0px;
						background: none;
						width: 150px;
						line-height: 90px;
						text-align: center;
						height: 80px;
						//图标
						.el-icon{
							color: #999;
							font-weight: 600;
							font-size: 24px;
						}
					}
					.el-upload-list__item {
						border: 1px solid #ccc;
						cursor: pointer;
						border-radius: 0px;
						background: none;
						width: 150px;
						line-height: 90px;
						text-align: center;
						height: 80px;
					}
				}
			}
		}
	}
	// 按钮盒子
	.formModel_btn_box {
		padding: 0 150px;
		display: flex;
		width: 100%;
		justify-content: flex-start;
		align-items: center;
		.formModel_cancel {
			border: 0px solid #27bacc;
			cursor: pointer;
			border-radius: 0px;
			padding: 0 40px;
			margin: 0 20px 0 0;
			color: #fff;
			background: #999;
			width: auto;
			font-size: 14px;
			line-height: 40px;
			transition: all 0.3s;
			height: 40px;
		}
		.formModel_cancel:hover {
		}
		
		.formModel_confirm {
			border: 0;
			cursor: pointer;
			border-radius: 0px;
			padding: 0 40px;
			margin: 0 20px 0 0;
			color: #fff;
			background: #113961;
			width: auto;
			font-size: 14px;
			line-height: 40px;
			transition: all 0.3s;
			height: 40px;
		}
		.formModel_confirm:hover {
		}
	}
</style>