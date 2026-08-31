// 统计区域子组件

@Builder
function MyBuilder():void{
  Text('')
}

@Component
export struct StateItem{

  icon : Resource = $r('app.media.img_practice_bg')
  name : string = ''
  fontColor : ResourceColor = Color.Black
  @BuilderParam statComp : ()=> void = MyBuilder ;     //插槽

  build() {
    Row() {
      Image(this.icon)
        .width(14)
        .height(14)
      Text(this.name)
        .fontSize(14)
        .margin({left:8})
        .fontColor(this.fontColor)

      Blank()

      //右边区域
      this.statComp()
    }
    .width('100%')
    .height(30)
  }


}