import CounterPage from './CounterPage'
import first from './MyFirst'

@Entry
@Component
struct TabsPage {
  // @State message: string = 'Hello World';

  @Builder
  myTabsBar(text:string,img:Resource){
    Row(){
      Image(img)
        .width(25)
        .height(25)
      Text(text)
    }
    .backgroundColor('#FFFFFB4')

  }


  build() {
    Column() {
      Tabs({barPosition:BarPosition.Start}){
        TabContent(){
          first()
        }
        .tabBar(this.myTabsBar('首页',$r('app.media.b')))
        .backgroundColor('#FFFFB4')

        TabContent(){
          CounterPage()
        }
        .tabBar(this.myTabsBar('计算器',$r('app.media.a')))
        .backgroundColor('#FCC1CE')
      }
      .vertical(true)
    }
    .height('100%')
    .width('100%')
  }
}