import CircleView from '../views/CircleView'
import MineView from '../views/MineView'
import PracticeView from '../views/PracticeView'

@Entry
@Component
struct Index {
  @StorageLink('currentTabIndex') currentTabIndex : number = 0


  build() {
    Tabs({index : $$this.currentTabIndex}){
      TabContent(){
        PracticeView()
      }.tabBar(this.tabBarBuilder(0,'答题',$r('app.media.ic_practice'),$r('app.media.ic_practice_selected')))

      TabContent(){
        CircleView()
      }.tabBar(this.tabBarBuilder(1,'圈子',$r('app.media.ic_circle'),$r('app.media.ic_circle_selected')))

      TabContent(){
        MineView()
      }.tabBar(this.tabBarBuilder(2,'我的',$r('app.media.ic_mine'),$r('app.media.ic_mine_selected')))
    }
    .barPosition(BarPosition.End)

  }

  @Builder
  tabBarBuilder(tabIndex:number,tabTitle:string,tabIcon:Resource,tabSelectedIcon:Resource){
    Column({space:5}){
      Image(this.currentTabIndex == tabIndex ? tabSelectedIcon : tabIcon)
        .width(25)
        .height(25)
      Text(tabTitle)
        .fontWeight(FontWeight.Medium)
        .fontColor(this.currentTabIndex == tabIndex ? '#bfcdb5' : '#7c7b7b')
    }
  }
}