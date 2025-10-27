
const dateUtils = require('../../utils/defautils')
const utils = require("../../utils/index.js")
const {
SendverificationCode,
register,
option,
    smscode,
follow
} = require('../../api/login.js')
const {
    levelOption,
    sheng,
} = require('../../api/index.js')
Page({
data: {
     lvxingshezhanghao:'',
     lvxingshemima:'',
     lvxingshexingming:'',
   touxiang:'../../static/upload.png',
   tempPathtouxiang:'../../static/upload.png',
xingbieList:"男,女".split(','),
xingbieIndex:null,
     shoujihao:'',
     shenfenzhenghao:'',

    registerContainerClass: "",

},

async onLoad() {










},
onUnload() {
},
async onShow() {





    this.setData({
            xingbieList:  "男,女".split(',')
    })





},







async  register(){
if (this.data.lvxingshezhanghao == "") {
wx.showToast({
title: '请输入旅行社账号',
icon: "none"
})
return;
}
if (this.data.lvxingshemima == "") {
wx.showToast({
title: '请输入旅行社密码',
icon: "none"
})
return;
}
if (this.data.lvxingshemima2=="") {
wx.showToast({
title: '请输入确认旅行社密码',
icon: "none"
})
return;
}
if (this.data.lvxingshemima !== this.data.lvxingshemima2) {
wx.showToast({
title: '旅行社密码与确认旅行社密码不一致!!',
icon: "none"
})
return;
}
    const myid = this.data.shenfenzhenghao.replace(/\s/g, '')
  if (myid== "") {
            }else if (!utils.validateIDCard(myid) ) {
wx.showToast({
title: '请输入有效身份证号',
icon: 'none'
})
return;
}









  const resultObj={
        lvxingshezhanghao:this.data.lvxingshezhanghao,
        lvxingshemima:this.data.lvxingshemima,
        lvxingshexingming:this.data.lvxingshexingming,
        touxiang:this.data.touxiang,
        xingbie: this.data.xingbieList?.length ? this.data.xingbieList[this.data.xingbieIndex] : "",
        shoujihao:this.data.shoujihao,
        shenfenzhenghao:this.data.shenfenzhenghao,
  }
    const name="lvxingshezhanghao"
    const password="lvxingshemima"
    const res = await register("lvxingshe", name, this.data[name],password , this.data[password], resultObj)
if (res.code == 0) {
wx.navigateTo({
url: '../login/login',
})
} else {
wx.showToast({
title: res.msg,
icon: "none"
})
}

}



});