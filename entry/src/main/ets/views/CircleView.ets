import { PostItem } from "../component/PostItem"
import { getAllPost } from "../http/Api"
import { PostInfo,postObj } from "../models/PostInfo"
import { AxiosResponse }from "@ohos/axios"
import { emitter } from "@kit.BasicServicesKit"

//202303038117 戴星亮

@Component
export default struct CircleView{
  scroller : Scroller = new Scroller()
  @StorageLink('token')@Watch('onTokenChange')token:string=''
  @State postInfoList : PostInfo[] =[]
  page:number=1
  total:number=0

 async  getPostInfoPage(){
    try {
      let response:AxiosResponse = await getAllPost(this.page,10)
      console.log('response'+JSON.stringify(response))
      response.data.data.records.forEach((post:postObj)=>{this.postInfoList.push(new PostInfo(post))})
      this.total = response.data.data.total
      this.page ++
    } catch (e) {
      console.error('getPostInfoPage请求失败：' + JSON.stringify(e))
    }
  }
  //刷新打卡记录的方法
  async refresh(){
    this.postInfoList = []
    this.page=1
    this.total=0
    this.getPostInfoPage()
  }
  //首次加载页面时触发
  aboutToAppear(): void {
    if (this.token) {
      this.getPostInfoPage()
    }
    //订阅打卡事件
    emitter.on({eventId:1},()=>{
      //收到打卡成功的事件后，刷新打卡记录
      this.refresh()
    })
  }

  onTokenChange(){
    if (this.token) {
      this.getPostInfoPage()
    }else{
      //若token不存在，表示未登录
      this.postInfoList=[]
      this.total=0
      this.page=0
    }
  }
  build() {
    Column(){
      Text('英语打卡页面')
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
      Divider()
        .color(Color.Black)
        .margin({left:20,right:20,top:10})
        .strokeWidth(2)
         if (this.token) {
           this.listBuilder()
         }else {
           this.unLoginBuilder()
         }
    }
    .width('100%')
    .height('100%')
    .padding({top:20})
  }
  @Builder unLoginBuilder(){
    Column({space:30}){
      Image($r('app.media.ic_unLogin_bg'))
        .width(180)
        .height(180)

      Text('未登录暂无数据')
        .fontSize(14)
        .fontColor('#989898')

      Button('去登录')
        .width(100)
        .height(35)
        .fontSize(14)
        .fontColor(Color.White)
        .backgroundColor('#43c6a0')
        .onClick(()=>{
          this.getUIContext().getRouter().pushUrl({url:'pages/LoginPage'})
        })
    }
    .width('100%')
    .layoutWeight(1)
    .justifyContent(FlexAlign.Center)

  }
  @Builder listBuilder(){
    Stack(){
      //列表
      List({scroller: this.scroller }){
        ForEach(this.postInfoList,(post:PostInfo)=>{
          ListItem(){
            PostItem({post:post})
          }
        })
      }.width('100%')
      .height('100%')
      .alignListItem(ListItemAlign.Center)
      .scrollBar(BarState.On)
      .edgeEffect(EdgeEffect.None)
      .onReachEnd(()=>{
        if (this.postInfoList.length === 0) {
          return
        }
        if (this.postInfoList.length < this.total) {
          this.getPostInfoPage()
        }else {
          this.getUIContext().getPromptAction().showToast({
            message:'到底啦'
          })
        }
      })

      //摁纽
      Column({space:20}){
        Button({type:ButtonType.Circle}){
          Image($r('app.media.ic_top'))
            .width(14)
            .height(14)

        }.width(40)
        .height(40)
        .backgroundColor(Color.Black)
        .opacity(0.5)
        //返回顶部
        .onClick(()=>{
          this.scroller.scrollToIndex(0,true)
        })

        Button({type:ButtonType.Circle}){
          Image($r('app.media.ic_refresh'))
            .width(14)
            .height(14)
        }.width(40)
        .height(40)
        .backgroundColor(Color.Black)
        .opacity(0.5)
        .onClick(()=>{
          this.refresh()
        })

      }
      .offset({x:-20,y:-50})
    }
    .width('100%')
    .layoutWeight(1)
    .alignContent(Alignment.BottomEnd)
  }
}
