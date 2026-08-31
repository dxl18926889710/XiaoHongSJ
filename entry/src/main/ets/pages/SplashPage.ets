//token持久化存储
PersistentStorage.persistProp('token','')

//currentTabIndex持久化存储
PersistentStorage.persistProp('currentTabIndex',0)

@Entry
@Component
struct SplashPage {
  //动画组件是否展示
  @State flag : boolean = false

  //logo动画效果
  logoEffect = TransitionEffect.asymmetric(
    TransitionEffect.OPACITY.combine(TransitionEffect.translate({x : -150})),
    TransitionEffect.IDENTITY
  ).animation({duration:1500})

  //文本动画效果
  textEffect = TransitionEffect.asymmetric(
    TransitionEffect.OPACITY.combine(TransitionEffect.translate({x : 150})),
    TransitionEffect.IDENTITY
  ).animation({duration:1500})

  onPageShow(): void {
    this.getUIContext().animateTo({
      duration:2000,
        onFinish:()=>{
        this.getUIContext().getRouter().replaceUrl({url:'pages/Index'})
      }
    },
      ()=>{
      this.flag = true
      }
    )
  }

  build() {
    Column(){
      if (this.flag){
        Image($r('app.media.ic_logo'))
          .width(90)
          .height(90)
          .margin({top:100,bottom:15})
          .transition(this.logoEffect)
        Text('快速单词记忆神器')
          .fontSize(22)
          .fontColor(Color.White)
          .fontWeight(FontWeight.Bold)
          .transition(this.textEffect)
      }

      Blank()

      Text('Welcome')
        .fontSize(12)
        .margin({bottom:30})
        .fontColor(Color.White)
        .fontWeight(FontWeight.Bold)

    }
    .width('100%')
    .height('100%')
    .backgroundImage($r('app.media.img_splash_bg'))
    .backgroundImageSize({width:'100%',height:'100%'})
  }
}