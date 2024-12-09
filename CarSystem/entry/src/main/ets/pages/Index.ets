// 从model导入导航按钮
import NavigationItemModel from '../model/NavigationItemModel'
import { NavigationItem } from '../component/NavigationItem'
// 导入子页面
import Page1 from '../pages/otherPages/Page1'
import Page2 from '../pages/otherPages/Page2'
import Page3 from '../pages/otherPages/Page3'
import Page4 from '../pages/otherPages/Page4'
import Page5 from '../pages/otherPages/Page5'
import Page6 from '../pages/otherPages/Page6'
import Page7 from '../pages/otherPages/Page7'
import Page8 from '../pages/otherPages/Page8'
@Entry
@Component
struct NavigationExample {

  @Provide('pageInfos') pageInfos: NavPathStack = new NavPathStack()


  //定义导航按钮列表
  @State navigationItemList: NavigationItemModel[] = [
    new NavigationItemModel('主页',$r('app.media.index'),false),
    new NavigationItemModel('车辆\n控制',$r('app.media.carControl'),false),
    new NavigationItemModel('灯光',$r('app.media.light'),false),
    new NavigationItemModel('能源',$r('app.media.power'),false),
    new NavigationItemModel('空调',$r('app.media.hair'),false),
    new NavigationItemModel('辅助\n空调',$r('app.media.fuair'),false),
    new NavigationItemModel('车辆状况',$r('app.media.carCondition'),false),
    new NavigationItemModel('屏幕\n显示',$r('app.media.show'),false)
  ]

  // 设置当前选中的按钮
  @State currentNavigationButton:NavigationItemModel = this.navigationItemList[0]

  // 定义一个构建器方法，根据名称选择页面
  @Builder
  PageMap(name: string) {
    if (name === "NavDestinationTitle0") {
      Page1()
    } else if (name === "NavDestinationTitle1") {
      Page2()
    } else if (name === "NavDestinationTitle2") {
      Page3()
    } else if (name === "NavDestinationTitle3") {
      Page4()
    } else if (name === "NavDestinationTitle4") {
      Page5()
    } else if (name === "NavDestinationTitle5") {
      Page6()
    } else if(name === "NavDestinationTitle6") {
      Page7()
    } else if (name === "NavDestinationTitle7"){
      Page8()
    }
  }

  // 定义导航项和功能按钮


  // 构建方法，定义组件的UI结构
  build() {
    Column() {
      Navigation(this.pageInfos) {

        // 导航选项卡
        List({ space: 12 }) {
          ForEach(this.navigationItemList, (item:NavigationItemModel,index) => {
            ListItem() {
              NavigationItem({ navigationItemModel: item}).margin({top: 10, bottom: 10})
            }
            .onClick(()=>{
              this.currentNavigationButton.active = false
              this.currentNavigationButton = item
              this.currentNavigationButton.active = true
              this.pageInfos.pushPath({ name: "NavDestinationTitle" + index})
            })
          })
        }
        .width("100%")
        // .margin({ top: 20 })
        .backgroundColor('#1F2937')
        .height('100%')
        .position({ left: 0, right: 0, top: 0, bottom: 0 })
      }
      .backgroundColor('#1F2937')
      .mode(NavigationMode.Split)
      .navDestination(this.PageMap)
      .hideBackButton(true)
      .hideToolBar(true)
      .hideTitleBar(true)
      .navBarWidth('5%')

    }
    .height('100%')
    .width('100%')
    .backgroundColor('#F1F3F5')

  }
}

