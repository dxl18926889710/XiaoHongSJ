import { createPost, login, sendCode } from '../http/Api'
import {AxiosResponse}from '@ohos/axios'
interface CreatePostData  {
  rightCount: number,
  answeredCount: number,
  timeUsed: number
}

//202303038117 戴星亮

@Entry
@Component
struct LoginPage {
  @State phone:string= ''
  @State code:string= ''
  @StorageLink('token')token:string=''
  @StorageLink('currentTabIndex') currentTabIndex:number=0
  build() {
    Column() {
      Image($r('app.media.ic_back'))
        .backStyle()
        .alignSelf(ItemAlign.Start)
        .onClick(() => {
          this.getUIContext().getRouter().back()
          //返回上一级页面
        })
      Blank()
      //验证登录模块
      Column() {

        Text('欢迎登录')
          .titleStyle()

        Row() {
          Image($r('app.media.ic_phone'))
            .icon()
          TextInput({ placeholder: '请输入手机号码' ,text:$$this.phone})
            .inputStyle()
            .type(InputType.Number)
        }

        Divider()
          .color(Color.Gray)
          .strokeWidth(2)


        Row() {
          Image($r('app.media.ic_code'))
            .icon()
          TextInput({ placeholder: '请输入验证码' ,text:$$this.code})
            .inputStyle()
            .type(InputType.Number)
          Button('获取验证码')
            .buttonExtendStyle(Color.White, Color.Black)
            .onClick(async ()=>{
              if(!this.phone){
                return this.getUIContext().getPromptAction().showToast({
                  message:'请输入手机号码'
                })
              }
              const res:AxiosResponse= await sendCode(this.phone)
              this.code = res.data.data

            })
        }.margin({top:18})

        Divider()
          .color(Color.Gray)
          .strokeWidth(2)
          .margin({right:120,bottom:40})


        Button('立即登录')
          .width('100%')
          .buttonExtendStyle(Color.Black, Color.White)
          .onClick(async () => {
            //登录
            if (!this.phone) {
              return this.getUIContext().getPromptAction().showToast({
                message:'请输入手机号码'
              })
            }

            if (!this.code) {
              return this.getUIContext().getPromptAction().showToast({
                message:'请输入验证码'
              })
            }

            const res:AxiosResponse= await login(this.phone,this.code)
            this.getUIContext().getPromptAction().showToast({
              message:'登陆成功'
            })
            this.token= res.data.data
            console.log('token' +this.token)
            setTimeout(()=>{
              this.getUIContext().getRouter().pushUrl({url:'pages/Index'})
            },1000)

            if(this.currentTabIndex==0){
              //答题页面跳转过来，发送打卡请求
              const params = this.getUIContext().getRouter().getParams() as CreatePostData

              await createPost({
                rightCount:params.rightCount,
                answeredCount:params.answeredCount,
                timeUsed:params.timeUsed
              })
              this.getUIContext().getPromptAction().showToast({message:'打卡成功即将跳转'})
              setTimeout(()=>{
                this.currentTabIndex=1
              },500)
              console.log('打卡')
            }

          })
        Row(){
          Text('登录即表示已同意')
            .fontSize(10)
            .fontColor('#9ca5bd')
          Text('《用户使用协议》')
            .fontSize(10)
            .fontColor('#61bbe1')
        }.margin({top:22})

      }
      //验证登录模块
      .formBgStyle()
      Row(){
        Image($r('app.media.ic_logo'))
          .width(36)
          .height(36)
        Text('小鸿速记单词神器')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .fontColor('#586d9d')
      }.margin({top:70})

      Text('Developed By Togogo')
        .fontSize(12)
        .margin(10)
        .fontColor('#586d9d')

    }
    .loginBgStyle()

  }

  @Styles
  icon() {
    .height(24)
    .width(24)
    .margin({ right: 12 })
  }

  @Styles
  formBgStyle() {
    .backgroundColor(Color.White)
    .borderRadius(20)
    .padding(30)
  }

  @Styles loginBgStyle(){
    .width('100%')
    .height('100%')
    .backgroundImage($r('app.media.img_login_bg'))
    .backgroundImageSize({width:'100%',height:'100%'})
    .padding({top:30,left:20,bottom:30,right:20})
  }
  @Styles backStyle(){
    .width(25)
    .height(20)
  }
}

@Extend(Button)
function buttonExtendStyle(bgColor:ResourceColor,fontColor:ResourceColor) {
  .type(ButtonType.Normal)
  .backgroundColor(bgColor)
  .fontColor(fontColor)
  .borderWidth(1)
  .borderRadius(5)
  .fontSize(14)
  .fontWeight(FontWeight.Medium)
}

@Extend(TextInput)
function inputStyle() {
  .height(40)
  .backgroundColor(Color.Transparent)
  .fontSize(12)
  .layoutWeight(1)
}

@Extend(Text)
function titleStyle() {
  .fontSize(22)
  .fontWeight(FontWeight.Bold)
  .margin({bottom:40})
}
