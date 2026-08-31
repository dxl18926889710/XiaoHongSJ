import { AnswerStatus, optionStatus } from "../models/enums"

@Component
export struct OptionButton{
  option : string = ''
  answer : string = ''
  //选择状态（默认、正确、错误）
  @State optionStatus : optionStatus = optionStatus.Default
  @Prop selectedOption : string
  @Prop @Watch('onAnswerStatusChange') answerStatus : AnswerStatus

  onAnswerStatusChange(){
    if (this.option ==this.answer) {
      this.optionStatus = optionStatus.Right
    }else {
      if (this.option == this.selectedOption) {
        this.optionStatus = optionStatus.Wrong
      }else {
        this.optionStatus = optionStatus.Default
      }
    }
  }

  getBgcolor(){
    switch (this.optionStatus){
      case optionStatus.Right:
        return '#1DBF7B'
      case optionStatus.Wrong:
        return '#FA635F'
      default :
        return Color.White
    }
  }

  build() {
    Stack(){
      Button(this.option)
        .optionButtonStyle({
          Bg:this.getBgcolor(),
          font: this.optionStatus == optionStatus.Default ? Color.Black : Color.White
        })
      if (this.optionStatus == optionStatus.Right){
        Image($r('app.media.ic_right'))
          .width(22)
          .height(22)
          .offset({x:10})
      }else if (this.optionStatus == optionStatus.Wrong) {
        Image($r('app.media.ic_wrong'))
          .width(22)
          .height(22)
          .offset({x:10})
      }
    }
    .alignContent(Alignment.Start)
  }
}

@Extend(Button)
// function optionButtonStyle(colorBg:Color,colorText:Color){
function optionButtonStyle(color:OptionButtonClass){
  .type(ButtonType.Normal)
  .width(240)
  .height(50)
  .borderRadius(8)
  .backgroundColor(color.Bg)
  .fontColor(color.font)
  .fontWeight(FontWeight.Medium)
}

interface OptionButtonClass{
  Bg:ResourceColor,
  font:ResourceColor
}