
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
     yonghuzhanghao:'',
     yonghumima:'',
     yonghuxingming:'',
   touxiang:'../../static/upload.png',
   tempPathtouxiang:'../../static/upload.png',
xingbieList:"男,女".split(','),
xingbieIndex:null,
     shoujihao:'',
     shenfenzhenghao:'',
     money:'',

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
if (this.data.yonghuzhanghao == "") {
wx.showToast({
title: '请输入用户账号',
icon: "none"
})
return;
}
if (this.data.yonghumima == "") {
wx.showToast({
title: '请输入用户密码',
icon: "none"
})
return;
}
if (this.data.yonghumima2=="") {
wx.showToast({
title: '请输入确认用户密码',
icon: "none"
})
return;
}
if (this.data.yonghumima !== this.data.yonghumima2) {
wx.showToast({
title: '用户密码与确认用户密码不一致!!',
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
        yonghuzhanghao:this.data.yonghuzhanghao,
        yonghumima:this.data.yonghumima,
        yonghuxingming:this.data.yonghuxingming,
        touxiang:this.data.touxiang,
        xingbie: this.data.xingbieList?.length ? this.data.xingbieList[this.data.xingbieIndex] : "",
        shoujihao:this.data.shoujihao,
        shenfenzhenghao:this.data.shenfenzhenghao,
        money:this.data.money,
  }
    const name="yonghuzhanghao"
    const password="yonghumima"
    const res = await register("yonghu", name, this.data[name],password , this.data[password], resultObj)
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