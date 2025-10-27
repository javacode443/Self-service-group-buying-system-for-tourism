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
    lvyoushijian:"请选择时间",
showlvyoushijian:false,
        zhusuList:"酒店,民宿".split(','),
        zhusuIndex:null,
    yusuan:"",
    zhuyishixiang:"",
    lvxingshezhanghao:"",
    yonghuzhanghao:"",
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
this.setData({
        zhusuList:  "酒店,民宿".split(',')
})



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
if(o=='lvyoushijian'){
this.setData({
  'ruleForm.lvyoushijian' : obj[o],
})
ro.lvyoushijian = true;
continue;
}
if(o=='zhusu'){
this.setData({
  'ruleForm.zhusu' : obj[o],
})
ro.zhusu = true;
continue;
}
if(o=='yusuan'){
this.setData({
  'ruleForm.yusuan' : obj[o],
})
ro.yusuan = true;
continue;
}
if(o=='userid'){
this.setData({
  'ruleForm.userid' : obj[o],
})
ro.userid = true;
continue;
}
if(o=='zhuyishixiang'){
this.setData({
  'ruleForm.zhuyishixiang' : obj[o],
})
ro.zhuyishixiang = true;
continue;
}
if(o=='lvxingshezhanghao'){
this.setData({
  'ruleForm.lvxingshezhanghao' : obj[o],
})
ro.lvxingshezhanghao = true;
continue;
}
if(o=='yonghuzhanghao'){
this.setData({
  'ruleForm.yonghuzhanghao' : obj[o],
})
ro.yonghuzhanghao = true;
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
const  def_5= null  ;
    this.data.zhusuList.map((v, index) => {
        if (v == data.zhusu|| (v == def_5 && def_5 !=null)) {
            this.setData({
                    zhusuIndex: index,
                    zhusu: v
            })
        }else if (this.data.zhusuList.length == 1) {
            this.setData({
                    zhusuIndex: 0,
                    zhusu: v,
                    zhusuList:[def_5]
            })
        }
    })




const url = wx.getStorageSync("baseURL") + "/"
const detailList = data
this.setData({
detailList,
     mudedi: data.mudedi,
     jiaotongfangshi: data.jiaotongfangshi,
     xiangmumingcheng: data.xiangmumingcheng,
        lvyoushijian:utils.getCurrentDate("yMDhms"),
     yusuan: data.yusuan,
     userid: data.userid,
     zhuyishixiang: data.zhuyishixiang,
     lvxingshezhanghao: data.lvxingshezhanghao,
     yonghuzhanghao: data.yonghuzhanghao,

});
//ss读取
let c = this.data
this.setData({
});

}



// ss读取
let sessionReadArr=[]
    let lvxingshezhanghao= getApp().globalData.userInfo.lvxingshezhanghao
    ro.lvxingshezhanghao=true
    this.setData({
            lvxingshezhanghao,
    })
    sessionReadArr.push('lvxingshezhanghao')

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








async zhusuChange(e) {
    const selectedIndex = e.detail.value;
    let  zhusu=this.data.zhusuList[selectedIndex]
    this.setData({
            zhusuIndex: selectedIndex,
            zhusu
    });},














































async submit() {
    let that = this
    var query = wx.createSelectorQuery();




if(this.data.lvyoushijian=="请选择旅游时间"){
this.setData({
        lvyoushijian:""
})

}







    const baseURL = wx.getStorageSync('baseURL') + "/"
    const regex = new RegExp(baseURL, "g");
const obj={
    mudedi: this.data. mudedi,
    jiaotongfangshi: this.data. jiaotongfangshi,
    xiangmumingcheng: this.data. xiangmumingcheng,
    lvyoushijian: this.data. lvyoushijian,
    zhusu: this.data. zhusu,
    yusuan: this.data. yusuan,
    userid: this.data. userid,
    zhuyishixiang: this.data. zhuyishixiang,
    lvxingshezhanghao: this.data. lvxingshezhanghao,
    yonghuzhanghao: this.data. yonghuzhanghao,
}
const detailId= getApp().globalData.detailId
const tableName= `lvyoujihua`

//跨表计算判断
    var obj2;
    var  ruleForm=obj
    obj2 = ruleForm
    this.data.refid==""? ruleForm['refid']= getApp().globalData.detailId:""
    ruleForm['userid']=getApp().globalData.userInfo.id
    var userInfo=getApp().globalData.userInfo


const sessionReadArr=this.data.sessionReadArr












                            ruleForm['lvyoushijian']=this.data.lvyoushijian




    if(this.data.zhusuList[this.data.zhusuIndex]==undefined ){
        wx.showToast({
            icon: "none",
            title: `住宿不能为空`,
        })
        return
    }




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
            let corssRes = await list(`lvyoujihua`, params)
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
await update(`lvyoujihua`, ruleForm)
}
else {
await add(`lvyoujihua`, ruleForm)
            }
        }


        }
        else {


//跨表计算
if (ruleForm.id) {
await update(`lvyoujihua`, ruleForm)
}
else {
await add(`lvyoujihua`, ruleForm)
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