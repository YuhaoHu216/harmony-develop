import { worker } from "@kit.ArkTS";
@Entry
@Component
export default struct Light {
  @State message: string = 'Light';
  workerInstance:worker.ThreadWorker = new worker.ThreadWorker('entry/ets/workers/MQTTWorker.ets')

  controllList:LightControll[] = [
    new LightControll("大灯",$r('app.media.light')),
    new LightControll("日间行车灯",$r('app.media.sun')),


  ]
  controllList2:LightControll2[] = [

    new LightControll("位置灯",$r('app.media.polight')),
    new LightControll("雾灯",$r('app.media.wu')),

  ]
  // lightlist:lightlist[] = [
  //
  //   new lightlist("远光灯",$r('app.media.car_control')),
  //   new lightlist("近光灯",$r('app.media.car_control')),
  //   new lightlist("自动大灯",$r('app.media.car_control')),
  //   new lightlist("智能远光灯",$r('app.media.car_control')),
  // ]

  @Builder
  MyControll(img:Resource,title:string){
    Toggle({type: ToggleType.Button,isOn:true}){
      Column(){
        Image(img)
          .width('6%')
          .margin('3')


        Text(title)
          .fontSize('12')
          .margin('3')
          .fontColor(Color.White)

      }
      .width('48%')
      .margin('0.5%')
      .height('10%')
      .backgroundColor(0x1f2937)
      .borderRadius('25')
    }
    .backgroundColor(0xcec4bb)
    .onClick(()=>{
      this.workerInstance.postMessageWithSharedSendable({name:'lighttest',open:true})
    })
  }


  build() {
    NavDestination(){
      Column(){
        //汽车图片
        Row(){
          Image($r('app.media.carlight'))
            .margin('5')

        }
        .height('35%')

        //汽车操作按键
        Row(){
          ForEach(this.controllList,(item:LightControll)=>{
            this.MyControll(item.image,item.title)

          })
        }
        // .backgroundColor(Color.Grey)

        Row(){
          ForEach(this.controllList2,(item:LightControll2)=>{
            this.MyControll(item.image,item.title)

          })
        }


        //汽车的信息
        Row(){
          Text('灯光亮度调节')
            .fontColor(Color.White)
            .position({ x: '10',y: '61%' })
        }
        .height('5%')
        .width('100%')
        .margin('0.5%')
        // .backgroundColor(Color.Grey)

        Row(){
          Text('  远光灯')
            .fontColor(Color.White)
            .width('10%')
          Toggle({ type: ToggleType.Switch, isOn: false })
            .position({ x: '93%' })
            .onChange((isOn: boolean) => {
              if(isOn) {
                this.workerInstance.postMessageWithSharedSendable({name:'lighttest1',open:true})
              }else {
                this.workerInstance.postMessageWithSharedSendable({name:'lighttest1',open:false})
              }
            })
        }
        .margin('0.5%')
        .width('98%')
        .height('6%')
        .backgroundColor(0x1f2937)
        .borderRadius('15')

        Row(){
          Text('  近光灯')
            .fontColor(Color.White)
            .width('10%')
          Toggle({ type: ToggleType.Switch, isOn: false })
            .position({ x: '93%' })
            .onChange((isOn: boolean) => {
              if(isOn) {
                this.workerInstance.postMessageWithSharedSendable({name:'lighttest2',open:true})
              }else {
                this.workerInstance.postMessageWithSharedSendable({name:'lighttest2',open:false})
              }
            })
        }
        .margin('0.5%')
        .width('98%')
        .height('6%')
        .backgroundColor(0x1f2937)
        .borderRadius('15')

        Row(){
          Text('  自动大灯')
            .fontColor(Color.White)
            .width('10%')
          Toggle({ type: ToggleType.Switch, isOn: false })
            .position({ x: '93%' })
            .onChange((isOn: boolean) => {
              if(isOn) {
                this.workerInstance.postMessageWithSharedSendable({name:'lighttest3',open:true})
              }else {
                this.workerInstance.postMessageWithSharedSendable({name:'lighttest3',open:false})
              }
            })
        }
        .margin('0.5%')
        .width('98%')
        .height('6%')
        .backgroundColor(0x1f2937)
        .borderRadius('15')

        Row(){
          Text('  智能远光灯')
            .fontColor(Color.White)
            .width('10%')
          Toggle({ type: ToggleType.Switch, isOn: false })
            .position({ x: '93%' })
            .onChange((isOn: boolean) => {
              if(isOn) {
                this.workerInstance.postMessageWithSharedSendable({name:'lighttest4',open:true})
              }else {
                this.workerInstance.postMessageWithSharedSendable({name:'lighttest4',open:false})
              }
            })
        }
        .margin('0.5%')
        .width('98%')
        .height('6%')
        .backgroundColor(0x1f2937)
        .borderRadius('15')

      }
      .width('100%')
      .position({ y: '3%' })
    }
    .backgroundColor('#111827')
    .hideTitleBar(true)



  }
}

class LightControll{  //复合数据类型：两个值
  title:string
  image:Resource

  constructor(title:string,image:Resource){
    this.title = title
    this.image = image
  }
}
class LightControll2{  //复合数据类型：两个值
  title:string
  image:Resource

  constructor(title:string,image:Resource){
    this.title = title
    this.image = image
  }
}
// class lightlist{  //复合数据类型：两个值
//   title:string
//   image:Resource
//
//   constructor(title:string,image:Resource){
//     this.title = title
//     this.image = image
//   }
// }