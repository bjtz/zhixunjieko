import { BreakPointConstants, BreakPointType, LogUtil } from 'basic';
import { HomeIndex } from 'home1';
import { ControlIndex } from 'control2';
import { ChatIndex } from 'chat3';
import { MyIndex } from 'my4';
import { TabBarModel } from '../models/TabBarModel';

@Entry
@Component
struct Index {
  @State message: string = 'Hello World';
  // 获取本地的存储的断点
  @StorageProp(BreakPointConstants.BREAK_POINT_KEY) bp: string = ''

  @State activeIcon: number = 0
  @State tabBars: TabBarModel[] = [
    {
      defaultIcon: $r('app.media.homenormal'),
      activeIcon: $r('app.media.homeactive'),
      label: '首页'
    },
    {
      defaultIcon: $r('app.media.homenormal'),
      activeIcon: $r('app.media.homeactive'),
      label: '设备管理'
    },
    {
      defaultIcon: $r('app.media.homenormal'),
      activeIcon: $r('app.media.homeactive'),
      label: '消息'
    },
    {
      defaultIcon: $r('app.media.homenormal'),
      activeIcon: $r('app.media.homeactive'),
      label: '数据资产'
    },
  ]

  // todo 测试是否拿到断点
  // aboutToAppear(): void {
  //   const test = new BreakPointType({
  //     sm: 100,
  //     md: 200,
  //     lg: 300
  //   }).getValue(this.bp)
  //   LogUtil.info(test,'===>')
  // }

  @Builder
  TabBarBuilder(item: TabBarModel, index: number) {
    Column() {
      // 图标
      Image(this.activeIcon === index ? item.activeIcon : item.defaultIcon)
        .width(24)
        .aspectRatio(1)
      // 文字
      Text(item.label)
        .fontSize(10)
        .margin({ top: 4 })
        .lineHeight(12)
        .fontColor(this.activeIcon === index ? '#2956F3' : '#A4A8C1')
    }
  }


  build() {
    Tabs({
      index: $$this.activeIcon
    }) {
      ForEach(this.tabBars,(item: TabBarModel,index: number) => {
        TabContent() {
          if ( index === 0 ) {
            HomeIndex()
          } else if ( index === 1 ) {
            ControlIndex()
          } else if ( index === 2 ) {
            ChatIndex()
          } else {
            MyIndex()
          }
        }
        .tabBar(this.TabBarBuilder(item,index))
      })
    }
    .barPosition(BarPosition.End)
    .backgroundColor('#FAFAFA')
}


}