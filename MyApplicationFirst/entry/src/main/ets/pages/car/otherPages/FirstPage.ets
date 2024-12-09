import { worker } from "@kit.ArkTS"

@Entry
@Component
export default struct FirstPage {

  MyWorker:worker.ThreadWorker = new worker.ThreadWorker('entry/ets/workers/MQTTWorker.ets')

  @Builder
  carControl(text:string,img:Resource){
    Column({space:10}){
      Image(img)
        .height(40)
        .width(40)


      Text(text)
    }
    .margin(60)
  }

  // 功能按钮的数组
  carControlList:CarControl[] = [
    new CarControl('充电口',$r('app.media.charge')),
    new CarControl('前舱门',$r('app.media.front')),
    new CarControl('后备箱',$r('app.media.end')),
    new CarControl('开门锁',$r('app.media.open')),
    new CarControl('重启系统',$r('app.media.restart')),
    new CarControl('开启车窗',$r('app.media.open_window')),
  ]




  build() {
    Column() {
      Row(){
        Text('状态栏')
      }
      .height('5%')
      .width('100%')
      .backgroundColor(Color.Blue)


      Row(){
        // Text('汽车图片')
        Image($r('app.media.maincar'))
          .height('100%')
          .width('85%')


      }
      .height('45%')
      .width('100%')
      .backgroundColor('#0F172A')
      .justifyContent(FlexAlign.Center)

      Row(){
        // Text('功能按钮')
        ForEach(this.carControlList,(item:CarControl)=>{
          this.carControl(item.text,item.img)
        })
      }
      .height('25%')
      .width('100%')
      .backgroundColor(Color.Gray)

      Row(){
        //一些状态
        Text('另外的显示')

      }
      .backgroundColor(Color.Red)
      .width('100%')
      .height('10%')

    }
    .height('100%')
    .width('100%')
    .onClick(()=> {
      this.MyWorker.postMessageWithSharedSendable({ name: '我的主页', open: true })
    })


  }
}

//创建汽车功能按钮的对象
class CarControl{
  text:string
  img:Resource

  constructor(text:string,img:Resource) {
    this.text = text
    this.img = img
  }

}

