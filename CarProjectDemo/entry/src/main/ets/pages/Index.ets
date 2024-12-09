import TabModel from '../model/IndexTabModel'
import { TabItem } from '../component/TabItem'
import { CarControll } from '../component/CarControll'
import { LightControll } from '../component/LightControll'

@Entry
@Component
struct Index {
  @State tabModels:TabModel[] = [
    new TabModel('车辆控制',$r('app.media.car_control'),false),
    // new TabModel('语音控制',$r('app.media.car_light'),false),
    new TabModel('灯光',$r('app.media.car_light'),false),
    new TabModel('能量',$r('app.media.car_energy'),false),
    new TabModel('驾驶',$r('app.media.car_drive'),false),
    new TabModel('辅助驾驶',$r('app.media.car_help_drive'),false),
    new TabModel('车辆状况',$r('app.media.car_info'),false),
    new TabModel('显示',$r('app.media.car_show'),false),
    new TabModel('连接',$r('app.media.car_connect'),false),
    new TabModel('声音',$r('app.media.car_audio'),false),
    new TabModel('智慧助手',$r('app.media.car_ai_help'),false),
    new TabModel('系统',$r('app.media.car_setting'),false),
  ]

  @Provide("pageInfo") pageInfo:NavPathStack = new NavPathStack()
  @State currentTabModel:TabModel = this.tabModels[0]

  @Builder
  titleBuilder() {
    Text("设置").width(100).fontColor('#E0D5CF').fontSize(50).fontWeight(700)
  }

  onPageShow(): void {
    this.pageInfo.replacePathByName(this.currentTabModel.name,"")
    this.currentTabModel.active = true
  }

  @Builder
  contentBuilder(name:string) {
    if (name == "车辆控制"){
      CarControll();
    } else if (name == "灯光"){
      LightControll()
    }else {
      Text(name).fontSize(30).fontColor(Color.White)
    }
  }

  build() {
    Column() {
      Navigation(this.pageInfo){
        List({space:5}){
          ForEach(this.tabModels,(item:TabModel,index)=>{
            ListItem(){
              TabItem({tabModel:item})
            }.onClick(()=>{
              console.log("激活")
              this.currentTabModel.active = false
              this.currentTabModel = item
              this.currentTabModel.active = true
              this.pageInfo.replacePathByName(item.name,"")
            })
          })
        }
      }.title(this.titleBuilder()).titleMode(NavigationTitleMode.Full).backgroundColor("#0A0C10")
      .mode(NavigationMode.Split)
      .navDestination(this.contentBuilder)
    }
    .height('100%')
    .width('100%')
  }
}