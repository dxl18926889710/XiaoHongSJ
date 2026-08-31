import { AxiosResponse } from '@ohos/axios'
import { info } from '../http/Api'
import { UserInfo } from '../models/PostInfo'

//202303038117 戴星亮

@Component
export default  struct MineView{

  @StorageLink('token') @Watch('onTokenChange') token : string = ''
  @State userInfo : UserInfo = {
    nickname : '',
    avatarUrl : ''
  }

  async onTokenChange(){
    if (this.token) {
      let res : AxiosResponse = await info()
      this.userInfo = res.data.data
    }else {
      this.userInfo = {} as  UserInfo
    }
  }

  async aboutToAppear(){
    if (this.token) {
      let res : AxiosResponse = await info()
      this.userInfo = res.data.data
    }
  }

  build() {
    Stack(){
      //头像
      Column(){
        Image(this.token ? this.userInfo.avatarUrl : $r('app.media.img_avatar'))
          .width(100)
          .height(100)
          .borderRadius(50)
          .onClick(()=>{
            if (!this.token) {
              this.getUIContext().getRouter().pushUrl({url:'pages/LoginPage'})
            }
          })

        Text(this.token ? this.userInfo.nickname : '暂未登录')
          .fontWeight(FontWeight.Bold)
          .fontSize(18)
          .fontColor(Color.Black)

        if (!this.token){
          Text('点击头像登录')
        }
      }
      .width('100%')
      .height('50%')
      .backgroundImage(this.token ? this.userInfo.avatarUrl : $r('app.media.img_avatar'))
      .backgroundImageSize({height:'100%',width:'100%'})
      .justifyContent(FlexAlign.Center)
      .backgroundBlurStyle(BlurStyle.Regular)


      Column({space:10}){

        this.mineItemBuilder($r('app.media.ic_mine_card'),'打卡记录',()=>{this.getUIContext().getRouter().pushUrl({url:'pages/MineHistoryPage'})})
        Divider()
        this.mineItemBuilder($r('app.media.ic_mine_update'),'检查更新',()=>{
          this.getUIContext().getPromptAction().showToast({
            message:'已经是最新版'
          })
        })
        Divider()
        this.mineItemBuilder($r('app.media.ic_mine_about'),'关于',()=>{
          this.getUIContext().getPromptAction().showToast({
            message:'没有关于'
          })
        })

        Blank()

        if (this.token){
          Button('退出登录')
            .width('100%')
            .backgroundColor(Color.Gray)
            .fontColor(Color.White)
            .fontSize(18)
            .onClick(()=>{
              this.token = ''
            })
        }
      }
      .padding(30)
      .backgroundColor(Color.White)
      .width('100%')
      .height('60%')
      .borderRadius({topRight:50,topLeft:50})
      .offset({y:'40%'})

    }
    .width('100%')
    .height('100%')
    .alignContent(Alignment.Top)
  }

  @Builder
  mineItemBuilder(icon:Resource , title:string , callback:()=> void) {
    Row({ space: 10 }) {
      Image(icon)
        .width(24)
        .height(24)
      Text(title)
        .fontWeight(FontWeight.Medium)
        .height(24)
      Blank()
      Image($r('app.media.ic_arrow_right'))
        .width(24)
        .height(24)
    }
    .width('100%')
    .height(40)
    .onClick(()=>{
      callback?.()
    })
  }
}