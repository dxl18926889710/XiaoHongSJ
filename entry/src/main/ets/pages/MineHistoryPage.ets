import { AxiosResponse } from '@ohos/axios'
import { getMyPost } from '../http/Api'
import { PostInfo, postObj } from '../models/PostInfo'
import { converMillSecondsTime } from '../utils/DateUtil'

//202303038117 戴星亮

@Entry
@Component
struct MineHistoryPage {
  page : number = 1
  total : number = 0

  @State minePostInfoList : PostInfo[] = []

  async getMyPostInfoList(page : number){
    let response : AxiosResponse = await getMyPost(page,10)
    response.data.data.records.forEach((post:postObj)=>{
      this.minePostInfoList.push(new PostInfo(post))
    })
    this.total = response.data.data.total
    this.page ++
  }

  onPageShow(): void {
    //每次打开清除一次
    this.minePostInfoList = []
    this.page = 1
    this.total = 0
    this.getMyPostInfoList(this.page)
  }

  build() {
    Column({space:10}){
      //返回/标题
      Row(){
        Image($r('app.media.ic_back'))
          .width(24)
          .height(24)
          .onClick(()=>{
            this.getUIContext().getRouter().back()
          })

        Text('打卡记录')
          .fontWeight(FontWeight.Bold)
          .fontSize(20)
          .layoutWeight(1)
          .textAlign(TextAlign.Center)

        Blank()
          .width(24)

      }
      .width('100%')

      Divider()

      List({space:10}){
        ForEach(this.minePostInfoList,(post:PostInfo)=>{
          ListItem(){
            this.MyHistoryCard(post)
          }
          .width('100%')
        })
      }
      .width('100%')
      .layoutWeight(1)
      .edgeEffect(EdgeEffect.Spring)
      .alignListItem(ListItemAlign.Center)
      .onReachEnd(()=>{
        //列表为空，或数据还没加载完（total 仍为 0）时不做判断，避免刚进页面就误弹提示
        if (this.minePostInfoList.length === 0 || this.total === 0) {
          return
        }
        if (this.minePostInfoList.length < this.total) {
           this.getMyPostInfoList(this.page)
        }else {
          this.getUIContext().getPromptAction().showToast({message:'没有更多数据了'})
        }
      })


    }
    .width('100%')
    .height('100%')
    .padding(10)
  }

  @Builder
  MyHistoryCard(post:PostInfo) {
    Row() {
      // 左侧文字区域
      Column({ space: 10 }) {
        Text(post.createTime)
          .fontSize(14)
          .fontColor('#666666')
          .fontWeight(FontWeight.Normal)

        Row({ space: 10 }) {
          Text('单词数：' + post.answeredCount)
            .fontSize(14)
          Text('准确率：' + (post.rightCount == 0 ? 0 : (post.rightCount/post.answeredCount*100).toFixed()+ '%'))
            .fontSize(14)
        }

        Text('用时：' + converMillSecondsTime(post.timeUsed))
          .fontSize(14)
      }
      .alignItems(HorizontalAlign.Start)

      // 右侧日历图标
      Stack() {
        Image($r('app.media.ic_history_date'))
          .width(60)
          .height(60)
        //日期
        Text(post.createTime.substring(8,10))
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
      }

    }
    .width('100%')
    .padding(10)
    .justifyContent(FlexAlign.SpaceBetween)
    .alignItems(VerticalAlign.Center)
    .borderRadius(16)
    .border({ width: 2, color: Color.Black  })
    .shadow({ radius: 20 })
  }
}