
import firstPage from './otherPages/FirstPage'
import None from './otherPages/None'
@Entry
@Component
struct MainPage {

  @Builder
  myTabsBar(text:string,img:Resource){
    Row(){
      Image(img)
        .width(25)
        .height(25)
      Text(text)
        .fontColor(Color.White)
    }
    .justifyContent(FlexAlign.Start)
    .backgroundColor('#FFFFFB4')
  }


  build() {
    Column() {
      Tabs({barPosition:BarPosition.Start}){
        TabContent(){
          firstPage()
        }
        .tabBar(this.myTabsBar('车辆控制',$r('app.media.car')))
        .backgroundColor('#FFFFB4')

        TabContent(){
          None()
        }
        .tabBar(this.myTabsBar('灯光',$r('app.media.light')))
        .backgroundColor('#FCC1CE')


        TabContent(){
          None()
        }
        .tabBar(this.myTabsBar('能源',$r('app.media.power')))
        .backgroundColor('#FCC1CE')

        TabContent(){
          None()
        }
        .tabBar(this.myTabsBar('空调',$r('app.media.air')))
        .backgroundColor('#FCC1CE')

        TabContent(){
          None()
        }
        .tabBar(this.myTabsBar('辅助空调',$r('app.media.air2')))
        .backgroundColor('#FCC1CE')

        TabContent(){
          None()
        }
        .tabBar(this.myTabsBar('车况',$r('app.media.car_condition')))
        .backgroundColor('#FCC1CE')

        TabContent(){
          None()
        }
        .tabBar(this.myTabsBar('显示',$r('app.media.show')))
        .backgroundColor('#FCC1CE')

        TabContent(){
          None()
        }
        .tabBar(this.myTabsBar('主页',$r('app.media.index')))
        .backgroundColor('#FCC1CE')
      }
      .vertical(true)
      .barWidth('10%')
    }
    .height('100%')
    .width('100%')
    .backgroundColor('#1E293B')
  }
}