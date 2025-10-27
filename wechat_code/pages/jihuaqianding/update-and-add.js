// pages/edit/edit.js
const {
detail,
option,
update,
add,
list,
    follow,
    faceMatch,
    session,
    rubbish,
    baiduIdentify
} = require("../../api/index.js")

const des = require('../../utils/des.js')
const utils = require("../../utils/index.js")

Page({

/**
* 页面的初始数据
*/
data: {
    baseURL:'',
    sessionReadArr:[],

detailList: null,
id: "",
cross:"",
ruleForm:{},
userid:getApp().globalData.userInfo.id,
userInfo:getApp().globalData.userInfo,
ro:{
},

    mudedi:"",
    jiaotongfangshi:"",
    xiangmumingcheng:"",
    zhusu:"",
    lvyoushijian:"请选择时间",
showlvyoushijian:false,
    yonghuzhanghao:"",
    yonghuxingming:"",
    yusuan:"",
    qiandingshijian:"请选择时间",
showqiandingshijian:false,
    zhuyishixiang:"",
},

/**
* 生命周期函数--监听页面加载
*/
async onLoad(options) {
    if(!this.data.userid){
        let nowTable = wx.getStorageSync("nowTable");
        const res = await session(nowTable)
        getApp().globalData.userInfo=res.data
    }
    let baseURL =wx.getStorageSync('baseURL') + '/'
const id = getApp().globalData.detailId
    this.setData({
        refid:id,
        baseURL
    })
//人脸识别


let  ro=this.data.ro
if(options?.cross){
var obj = wx.getStorageSync('crossObj');
for (var o in obj){
if(o=='mudedi'){
this.setData({
  'ruleForm.mudedi' : obj[o],
})
ro.mudedi = true;
continue;
}
if(o=='jiaotongfangshi'){
this.setData({
  'ruleForm.jiaotongfangshi' : obj[o],
})
ro.jiaotongfangshi = true;
continue;
}
if(o=='xiangmumingcheng'){
this.setData({
  'ruleForm.xiangmumingcheng' : obj[o],
})
ro.xiangmumingcheng = true;
continue;
}
if(o=='zhusu'){
this.setData({
  'ruleForm.zhusu' : obj[o],
})
ro.zhusu = true;
continue;
}
if(o=='lvyoushijian'){
this.setData({
  'ruleForm.lvyoushijian' : obj[o],
})
ro.lvyoushijian = true;
continue;
}
if(o=='yonghuzhanghao'){
this.setData({
  'ruleForm.yonghuzhanghao' : obj[o],
})
ro.yonghuzhanghao = true;
continue;
}
if(o=='yonghuxingming'){
this.setData({
  'ruleForm.yonghuxingming' : obj[o],
})
ro.yonghuxingming = true;
continue;
}
if(o=='yusuan'){
this.setData({
  'ruleForm.yusuan' : obj[o],
})
ro.yusuan = true;
continue;
}
if(o=='qiandingshijian'){
this.setData({
  'ruleForm.qiandingshijian' : obj[o],
})
ro.qiandingshijian = true;
continue;
}
if(o=='zhuyishixiang'){
this.setData({
  'ruleForm.zhuyishixiang' : obj[o],
})
ro.zhuyishixiang = true;
continue;
}
if(o=='userid'){
this.setData({
  'ruleForm.userid' : obj[o],
})
ro.userid = true;
continue;
}
}
  let  statusColumnName=wx.getStorageSync('statusColumnName');
    statusColumnName=statusColumnName.replace('[',"").replace(']',"");
    this.setData({
        ro,
        cross:options?.cross,
        statusColumnName
    })
}

if(id){
// 如果上一级页面传递了id，获取改id数据信息
const   data=getApp().globalData.detailList


const url = wx.getStorageSync("baseURL") + "/"
const detailList = data
this.setData({
detailList,
     mudedi: data.mudedi,
     jiaotongfangshi: data.jiaotongfangshi,
     xiangmumingcheng: data.xiangmumingcheng,
     zhusu: data.zhusu,
        lvyoushijian:utils.getCurrentDate("yMDhms"),
     yonghuzhanghao: data.yonghuzhanghao,
     yonghuxingming: data.yonghuxingming,
     yusuan: data.yusuan,
        qiandingshijian:utils.getCurrentDate("yMDhms"),
     zhuyishixiang: data.zhuyishixiang,
     userid: data.userid,

});
//ss读取
let c = this.data
this.setData({
});

}



// ss读取
let sessionReadArr=[]
    let yonghuzhanghao= getApp().globalData.userInfo.yonghuzhanghao
    ro.yonghuzhanghao=true
    this.setData({
            yonghuzhanghao,
    })
    sessionReadArr.push('yonghuzhanghao')
    let yonghuxingming= getApp().globalData.userInfo.yonghuxingming
    ro.yonghuxingming=true
    this.setData({
            yonghuxingming,
    })
    sessionReadArr.push('yonghuxingming')

this.setData({
cross:options?.cross,
ro,
id,
 sessionReadArr

})




},

getUUID () {
return new Date().getTime();
},
onUnload: function () {
console.log('页面被卸载，执行销毁操作');
},
onShow() {









this.setData({
        qiandingshijian:utils.getCurrentDate("yMDhms")
})



},













































onlvyoushijianTap(){
this.setData({
    showlvyoushijian: true,
})
},
lvyoushijianTap(e) {
this.setData({
    lvyoushijian: e.detail.data
})

},
































onqiandingshijianTap(){
this.setData({
    showqiandingshijian: true,
})
},
qiandingshijianTap(e) {
this.setData({
    qiandingshijian: e.detail.data
})

},






















async submit() {
    let that = this
    var query = wx.createSelectorQuery();





if(this.data.lvyoushijian=="请选择旅游时间"){
this.setData({
        lvyoushijian:""
})

}




if(this.data.qiandingshijian=="请选择签订时间"){
this.setData({
        qiandingshijian:""
})

}



    const baseURL = wx.getStorageSync('baseURL') + "/"
    const regex = new RegExp(baseURL, "g");
const obj={
    mudedi: this.data. mudedi,
    jiaotongfangshi: this.data. jiaotongfangshi,
    xiangmumingcheng: this.data. xiangmumingcheng,
    zhusu: this.data. zhusu,
    lvyoushijian: this.data. lvyoushijian,
    yonghuzhanghao: this.data. yonghuzhanghao,
    yonghuxingming: this.data. yonghuxingming,
    yusuan: this.data. yusuan,
    qiandingshijian: this.data. qiandingshijian,
    zhuyishixiang: this.data. zhuyishixiang,
    userid: this.data. userid,
}
const detailId= getApp().globalData.detailId
const tableName= `jihuaqianding`

//跨表计算判断
    var obj2;
    var  ruleForm=obj
    obj2 = ruleForm
    this.data.refid==""? ruleForm['refid']= getApp().globalData.detailId:""
    ruleForm['userid']=getApp().globalData.userInfo.id
    var userInfo=getApp().globalData.userInfo


const sessionReadArr=this.data.sessionReadArr
                            ruleForm['mudedi']=this.data.mudedi




                            ruleForm['jiaotongfangshi']=this.data.jiaotongfangshi




                            ruleForm['xiangmumingcheng']=this.data.xiangmumingcheng








                            ruleForm['lvyoushijian']=this.data.lvyoushijian












                            ruleForm['yusuan']=this.data.yusuan












                            ruleForm['userid']=this.data.userid







    //更新跨表属性
    var crossuserid;
    var crossrefid;
    var crossoptnum;

    if(this.data.cross) {
        wx.setStorageSync('crossCleanType', true);
        var statusColumnName = wx.getStorageSync('statusColumnName');
        if (statusColumnName != '') {
                obj2 = wx.getStorageSync('crossObj');
            if (!statusColumnName.startsWith("[")) {
                for (var o in obj2) {
                    if (o == statusColumnName) {
                        obj2[o] = statusColumnValue;
                    }

                }
                var table = wx.getStorageSync('crossTable');
                 await update(table, obj2)
            } else {

                crossuserid =getApp().globalData.userInfo.id
                crossrefid =  this.data.id
                crossoptnum = wx.getStorageSync('statusColumnName');
                crossoptnum = crossoptnum.replace(/\[/, "").replace(/\]/, "");
                            }
        }
    }
    this.data.cross ? (crossrefid = this.data.id, crossuserid = getApp().globalData.userInfo.id) : ""

        if(crossrefid && crossuserid) {
            ruleForm['crossuserid'] = getApp().globalData.userInfo.id
            ruleForm['crossrefid'] =this.data.id

            this.setData({
                ruleForm
            })
            let params = {
                page: 1,
                limit: 10,
                crossuserid: crossuserid,
                crossrefid: crossrefid,
            }
                        const tips = wx.getStorageSync('tips')
            let corssRes = await list(`jihuaqianding`, params)
            crossoptnum = wx.getStorageSync('statusColumnName');
            crossoptnum = crossoptnum.match(/\d+/g);
            if (corssRes.data.total >= parseInt(crossoptnum)) {
                wx.showToast({
                    icon: "none",
                    title: tips,
                })
                                wx.removeStorageSync('crossCleanType');
                return ;
            }
            else {


//跨表计算











if (ruleForm.id) {
await update(`jihuaqianding`, ruleForm)
}
else {
await add(`jihuaqianding`, ruleForm)
            }
        }


        }
        else {


//跨表计算
if (ruleForm.id) {
await update(`jihuaqianding`, ruleForm)
}
else {
await add(`jihuaqianding`, ruleForm)
            }
        }
getApp().globalData.editorContent=''
wx.showToast({
title: '提交成功',
icon: "none"
})

            const preId = getApp().globalData.detailId
            let res = await detail(table, preId)
            getApp().globalData.detailList = res.data
            wx.navigateBack({
                delta: 1,
                complete: () => {
                    // 触发事件通知，传递需要更新的数据
                    const pages = getCurrentPages();
                    if (pages.length >= 1) {
                        const prePage = pages[pages.length - 1];
                        prePage.onLoad(); //
                    }
                }
            })













 },

onHide() {

},

/**
* 生命周期函数--监听页面卸载
*/
onUnload() {

},


/**
* 页面相关事件处理函数--监听用户下拉动作
*/
onPullDownRefresh() {

},

/**
* 页面上拉触底事件的处理函数
*/
onReachBottom() {

},

/**
* 用户点击右上角分享
*/
onShareAppMessage() {

}
})