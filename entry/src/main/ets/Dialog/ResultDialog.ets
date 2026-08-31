import { StateItem } from '../component/StateItem'
import { createPost } from '../http/Api'
import { converMillSecondsTime } from '../utils/DateUtil'
import { emitter } from '@kit.BasicServicesKit'

//初始化函数
@Builder
function MyResetPractice():void{}
@Builder
function MyStartPractice():void{}

@CustomDialog
export struct ResultDialog{
  @Link answeredCount : number

  @Link rightCount : number

  @Link timeUsed : number

  resetPractice : ()=> void = MyResetPractice

  StartPractice : ()=> void = MyStartPractice

  controller : CustomDialogController = new CustomDialogController({
    builder: ResultDialog
  })

  @StorageLink('token') token : string = ''

  @StorageLink('currentTabIndex') currentTabIndex : number = 0

  build() {
    Column({space:10}){
      Image($r('app.media.ic_close'))
        .width(25)
        .height(25)
        .alignSelf(ItemAlign.End)
        .onClick(()=>{
          this.controller.close()
          this.resetPractice()
        })

      Column({space:10}){
        Image($r('app.media.img_post'))
          .width('100%')
          .borderRadius(10)
        //用时
        StateItem({icon:$r('app.media.ic_timer'),name:'用时'}){
          Text(converMillSecondsTime(this.timeUsed))
        }
        //准确率
        StateItem({icon:$r('app.media.ic_accuracy'),name:'准确率'}){
          Text(this.answeredCount == 0 ? '0%' : (this.rightCount/this.answeredCount*100).toFixed() + '%')
            .width(100)
            .textAlign(TextAlign.End)
        }
        //个数
        StateItem({icon:$r('app.media.ic_count'),name:'个数'}){
          Text(this.answeredCount.toString())
        }

        Divider()

        Row({space:30}){
          Button('再来一遍')
            .controlButtonStyle(Color.White,Color.Black,Color.Black)
            .onClick(()=>{
              this.controller.close()
              this.resetPractice()
              this.StartPractice()
            })
          Button(this.token ? '立即打卡' : '登陆打卡')
            .controlButtonStyle(Color.Black,Color.Black,Color.White)
            .onClick(async ()=>{
              this.controller.close()
              if (this.token) {
                //打卡
                //已登录：发送打卡请求，跳转圈子页面
                await createPost({
                  rightCount:this.rightCount,
                  answeredCount: this.answeredCount,
                  timeUsed : this.timeUsed
                })
                emitter.emit({eventId:1})
                this.getUIContext().getPromptAction().showToast({
                  message:'打卡成功，即将跳转'
                })
                setTimeout(()=>{
                  this.currentTabIndex = 1
                },500)
              }else {
                //未登录
                this.getUIContext().getRouter().pushUrl({
                  url: 'pages/LoginPage',
                  params: {
                    rightCount: this.rightCount,
                    answeredCount: this.answeredCount,
                    timeUsed: this.timeUsed
                  }
                })
              }
            })
        }

      }
      .padding(20)
      .width('100%')
      .borderRadius(10)
      .backgroundColor(Color.White)
    }
    .width('80%')
    .backgroundColor(Color.Transparent)

  }
}

@Extend(Button)
function controlButtonStyle(bgColor:ResourceColor,borderColor:ResourceColor,fontColor:ResourceColor) {
  .border({
    width: 1,
    color: borderColor
  })
  .backgroundColor(bgColor)
  .fontColor(fontColor)
}