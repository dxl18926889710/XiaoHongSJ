import { OptionButton } from "../component/OptionButton"
import { StateItem } from "../component/StateItem"
import { ResultDialog } from "../Dialog/ResultDialog"
import { AnswerStatus, PracticeStatus } from "../models/enums"
import { getRandomQuestions, Question } from "../models/Question"
import StartOptions from "@ohos.app.ability.StartOptions"
import { PostInfo } from "../models/PostInfo"


//202303038117 戴星亮

@Component
export default  struct PracticeView{
  //创建定时器实例
  timerController : TextTimerController = new TextTimerController()

  @State practiceState : PracticeStatus = PracticeStatus.Stopped

  //存储题目个数的变量
  @State totalCount : number = 5

  //存储题目的数组，调用models的question.ets文件随机抽取题目
  @State questions : Question[] = getRandomQuestions(this.totalCount)

  //存储当前题目的索引
  @State currentIndex : number = 0

  //列举选择答案状态
  @State answerStatus : AnswerStatus = AnswerStatus.answering

  //存储当前题目选择的答案
  @State selectOption : string = ''

  //回答题目的数量
  @State answeredCount : number = 0

  //回答正确的数量
  @State rightCount : number = 0

  //答题时间
  @State timeUsed : number = 0

  //初始化一个弹窗控制器，用来控制弹窗的显示与关闭
  dialogController : CustomDialogController = new CustomDialogController({
    builder : ResultDialog({
      answeredCount: $answeredCount,
      rightCount: $rightCount,
      timeUsed : $timeUsed,
      resetPractice : ()=>{
        this.questions = getRandomQuestions(this.totalCount)
        this.currentIndex = 0
        this.answeredCount = 0
        this.rightCount = 0
        this.timeUsed = 0
        this.timerController.reset()
        this.answerStatus = AnswerStatus.answering
      },
      StartPractice:()=>{
        this.timerController.start()
        this.practiceState = PracticeStatus.Running
      }
    }),
    autoCancel : false,
    customStyle : true
  })


  build() {
    Column(){
      //1.统计面板
      Column({space:5}) {
        StateItem({icon:$r('app.media.ic_accuracy'),name:'准确率'}){
          Text(this.answeredCount == 0 ? '0%' : (this.rightCount/this.answeredCount*100).toFixed() + '%')
            .width(100)
            .textAlign(TextAlign.Center)
        }
        StateItem({icon:$r('app.media.ic_progress'),name:'速度'}){
          Progress({value:this.answeredCount,total:this.totalCount})
            .width(100)
        }
        StateItem({icon:$r('app.media.ic_count'),name:'个数'}){
          Button(this.totalCount.toString())
            .width(100)
            .backgroundColor('#ebebeb')
            .height(25)
            .fontColor(Color.Black)
            .onClick(()=>{
              this.getUIContext().showTextPickerDialog({
                range:['5','10','15','20'],
                value:'',
                onAccept:(res)=>{
                  this.totalCount = parseInt(res.value as string)

                  this.questions = getRandomQuestions(this.totalCount)
                }
              })
            })
        }
        StateItem({icon:$r('app.media.ic_timer'),name:'用时'}){
          TextTimer({controller:this.timerController})
            .onTimer((utc,elapsedTime)=>{
              this.timeUsed = elapsedTime
            })
        }
      }
      .stateBgStyle()

      //2.单词展示
      Column(){
        Text(this.questions[this.currentIndex].word)
          .wordStyle()
        Text(this.questions[this.currentIndex].sentence)
          .sentenceStyle()

      }

      //3.单词选项
      Column({space:10}){
        ForEach(this.questions[this.currentIndex].options,(option:string)=>{
          OptionButton({
            option:option,
            answer:this.questions[this.currentIndex].answer,
            selectedOption : this.selectOption,
            answerStatus : this.answerStatus
          })
            .onClick(()=>{
              //判断练习状态
              if (this.practiceState !== PracticeStatus.Running) {
                this.getUIContext().getPromptAction().showToast({
                  message:'请点击开始测试!'
                })
                return
              }

              //防止连点：本题已答过则直接忽略，避免重复计数和重复调度跳题导致越界闪退
              if (this.answerStatus === AnswerStatus.answered) {
                return
              }

              this.selectOption = option
              this.answerStatus = AnswerStatus.answered

              //统计答题的数量
              this.answeredCount++
              //判断题目是否回答正确，记录正确数量
              if (option == this.questions[this.currentIndex].answer) {
                this.rightCount ++
              }

              //跳转下一个题目
              if (this.currentIndex < this.questions.length-1 ) {
                setTimeout(()=>{
                  this.currentIndex ++
                  this.answerStatus = AnswerStatus.answering
                  this.selectOption = ''
                },500)
              }else {
                //停止计时器
                this.timerController.pause()
                //改变状态
                this.practiceState = PracticeStatus.Stopped
                //弹出结果窗口
                this.dialogController.open()
              }

              // if (this.currentIndex == this.questions.length-1) {
              //
              // }

            })
        },(option:string)=>this.questions[this.currentIndex].word + option)
      }

      //4.控制按钮
      Row({space:40}){
        Button('结束测试')
          .controlButtonStyle(
            Color.Transparent,
            this.practiceState == PracticeStatus.Stopped ? Color.Gray : Color.Black,
            this.practiceState == PracticeStatus.Stopped ? Color.Gray : Color.Black)
          .enabled(this.practiceState !== PracticeStatus.Stopped)
          .onClick(()=>{
            //暂停计时器（保留已用时间；不能 reset，否则提前结束时用时会清零）
            this.timerController.pause()
            //切换状态
            this.practiceState = PracticeStatus.Stopped
            //打开结果弹窗
            this.dialogController.open()
          })

        Button(this.practiceState == PracticeStatus.Running ? '暂停测试' :'开始测试')
          .controlButtonStyle(
            this.practiceState == PracticeStatus.Running ? Color.Gray : Color.Black,
            this.practiceState == PracticeStatus.Running ? Color.Gray : Color.Black,
            Color.White)
          .onClick(()=>{
            //开始计时器
            this.timerController.start()
            if (this.practiceState == PracticeStatus.Running ) {
              //切换状态
              this.practiceState = PracticeStatus.Paused
              //暂停计时器
              this.timerController.pause()
            }else {
              this.practiceState = PracticeStatus.Running
            }
          })
      }
      .justifyContent(FlexAlign.Center)
      .width('90%')


    }
    .PracticeBgStyle()
  }

  @Styles
  stateBgStyle() {
    .width('90%')
    .backgroundColor(Color.White)
    .borderRadius(10)
    .padding(10)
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

@Extend(Button)
function optionButtonStyle() {
  .type(ButtonType.Normal)
  .width(240)
  .height(50)
  .borderRadius(8)
  .backgroundColor(Color.White)
  .fontColor(Color.Black)
  .fontWeight(FontWeight.Medium)
}

@Extend(Text)
function wordStyle() {
  .fontSize(50)
  .fontWeight(FontWeight.Bold)
}

@Extend(Text)
function sentenceStyle() {
  .fontSize(14)
  .height(40)
  .fontWeight(FontWeight.Medium)
  .fontColor('#9da4a7')
}

@Extend(Column)
function PracticeBgStyle(){
  .width('100%')
  .height('100%')
  .backgroundImage($r('app.media.img_practice_bg'))
  .backgroundImageSize({width:'100%',height:'100%'})
  .justifyContent(FlexAlign.SpaceEvenly)
}