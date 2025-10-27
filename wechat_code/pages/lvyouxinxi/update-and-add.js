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
    zhusu:"",
    jingdiantuijian:"",
    lvyoushijian:"请选择时间",
showlvyoushijian:false,
    tupian:"",
groupprice: '0',
grouppeople: '0',
curpeople: '0',
sfsh: '待审核',
price: '0',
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
if(o=='zhusu'){
this.setData({
  'ruleForm.zhusu' : obj[o],
})
ro.zhusu = true;
continue;
}
if(o=='jingdiantuijian'){
this.setData({
  'ruleForm.jingdiantuijian' : obj[o],
})
ro.jingdiantuijian = true;
continue;
}
if(o=='zhuyishixiang'){
this.setData({
  'ruleForm.zhuyishixiang' : obj[o],
})
ro.zhuyishixiang = true;
continue;
}
if(o=='lvyoushijian'){
this.setData({
  'ruleForm.lvyoushijian' : obj[o],
})
ro.lvyoushijian = true;
continue;
}
if(o=='tupian'){
this.setData({
  tupianPath :baseURL+ obj[o].split(",")[0],
})
ro.tupian = true;
continue;
}
if(o=='groupprice'){
this.setData({
  'ruleForm.groupprice' : obj[o],
})
ro.groupprice = true;
continue;
}
if(o=='grouppeople'){
this.setData({
  'ruleForm.grouppeople' : obj[o],
})
ro.grouppeople = true;
continue;
}
if(o=='curpeople'){
this.setData({
  'ruleForm.curpeople' : obj[o],
})
ro.curpeople = true;
continue;
}
if(o=='clicktime'){
this.setData({
  'ruleForm.clicktime' : obj[o],
})
ro.clicktime = true;
continue;
}
if(o=='price'){
this.setData({
  'ruleForm.price' : obj[o],
})
ro.price = true;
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
     zhusu: data.zhusu,
     jingdiantuijian: data.jingdiantuijian,
     zhuyishixiang: data.zhuyishixiang,
        lvyoushijian:utils.getCurrentDate("yMDhms"),
        tupian:data?.tupian?.split(',')[0],
        tupianPath:baseURL+data?.tupian?.split(',')[0],
        groupprice: '0',

        grouppeople: '0',

        curpeople: '0',

        sfsh: '待审核',

     shhf: data.shhf,
        clicktime:utils.getCurrentDate("yMDhms"),
        price: '0',


});
//ss读取
let c = this.data
this.setData({
});

}



// ss读取
let sessionReadArr=[]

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













































zhuyishixiangInput(e) {
this.setData({
        zhuyishixiang: e.detail.value // 每次输入变化时更新文本框的值
});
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








uploadtupian() {
wx.chooseImage({
count: 1,
sizeType: ['compressed'],
sourceType: ['album', 'camera'],
success: async (res) => {
    const tempFilePaths = res.tempFilePaths;
    // 本地临时图片的路径
    this.setData({
            tupianPath: tempFilePaths[0]
    })
    let _this = this;
    // 上传网络图片
    const baseURL = wx.getStorageSync('baseURL')
    wx.uploadFile({
        url: `${baseURL}/file/upload`,
        filePath: res.tempFilePaths[0],
        name: 'file',
        header: {
            'Token': wx.getStorageSync('token')
        },
        success: (uploadFileRes) => {
            let result = JSON.parse(uploadFileRes.data);
            // result.file是上传成功为网络图片的名称
            if (result.code == 0) {
                this.setData({
                        tupian: 'file/' + result.file
                })
            } else {
                wx.showToast({
                    title: result.msg,
                    icon: 'none',
                    duration: 2000
                });
            }
        }
    })

    this.setData({
        face: tempFilePaths[0]
    });

}
})
},








































shhfInput(e) {
this.setData({
        shhf: e.detail.value // 每次输入变化时更新文本框的值
});
},









onclicktimeTap(){
this.setData({
    showclicktime: true,
})
},
clicktimeTap(e) {
this.setData({
    clicktime: e.detail.data
})

},














async submit() {
    let that = this
    var query = wx.createSelectorQuery();
    // 在 Page 中的某个方法中调用

    query.select('#zhuyishixiang').boundingClientRect();
    query.exec(function (res) {
        //res就是 所有标签为v1的元素的信息 的数组
        that.setData({
        zhuyishixiang: res[0].dataset.info
        })
    })






if(this.data.lvyoushijian=="请选择旅游时间"){
this.setData({
        lvyoushijian:""
})

}







if(this.data.clicktime=="请选择最近点击时间"){
this.setData({
        clicktime:""
})

}


    const baseURL = wx.getStorageSync('baseURL') + "/"
    const regex = new RegExp(baseURL, "g");
const obj={
    mudedi: this.data. mudedi,
    jiaotongfangshi: this.data. jiaotongfangshi,
    zhusu: this.data. zhusu,
    jingdiantuijian: this.data. jingdiantuijian,
    lvyoushijian: this.data. lvyoushijian,
        tupian:this.data.tupian?.replace(regex, ""),
        groupprice: this.data. groupprice,
    grouppeople: this.data. grouppeople,
    curpeople: this.data. curpeople,
    sfsh: this.data. sfsh,
    price: this.data. price,
    zhuyishixiang:this.data. zhuyishixiang,
}
const detailId= getApp().globalData.detailId
const tableName= `lvyouxinxi`

//跨表计算判断
    var obj2;
    var  ruleForm=obj
    obj2 = ruleForm
    this.data.refid==""? ruleForm['refid']= getApp().globalData.detailId:""
    ruleForm['userid']=getApp().globalData.userInfo.id
    var userInfo=getApp().globalData.userInfo


const sessionReadArr=this.data.sessionReadArr
                            ruleForm['mudedi']=this.data.mudedi



























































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
            let corssRes = await list(`lvyouxinxi`, params)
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
await update(`lvyouxinxi`, ruleForm)
}
else {
await add(`lvyouxinxi`, ruleForm)
            }
        }


        }
        else {


//跨表计算
if (ruleForm.id) {
await update(`lvyouxinxi`, ruleForm)
}
else {
await add(`lvyouxinxi`, ruleForm)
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