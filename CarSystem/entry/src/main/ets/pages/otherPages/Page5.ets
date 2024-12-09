import { worker } from "@kit.ArkTS";
@Entry
@Component
export default struct Page5 {
  @State message: string = 'Light';
  workerInstance:worker.ThreadWorker = new worker.ThreadWorker('entry/ets/workers/MQTTWorker.ets')

  controllList:LightControll[] = [
    new LightControll("开关",$r('app.media.kaiguan')),
    new LightControll("制冷",$r('app.media.snow')),
    new LightControll("制热",$r('app.media.sun')),
    new LightControll("通风",$r('app.media.wind')),

  ]


  @Builder
  MyControll(img:Resource,title:string){
    Toggle({type: ToggleType.Button,isOn:true}){
      Column(){
        Image(img)
          .width('9%')
          .margin('10')


        Text(title)
          .fontSize('14')
          .margin('0')
          .fontColor(Color.White)

      }
      .width('24%')
      .margin('0.5%')
      .height('10%')
      .backgroundColor(0x1f2937)
      .borderRadius('25')
    }
    .backgroundColor(0xcec4bb)
    .onClick(()=>{
      this.workerInstance.postMessageWithSharedSendable({name:'airtest',open:true})
    })
  }


  build() {
    NavDestination(){
      Column(){
        //汽车图片
        Row(){
          Image($r('app.media.air'))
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




        //汽车的信息
        Row(){
          Text('温度控制')
            .fontColor(Color.White)
            .position({ x: '10',y: '40%' })
        }
        .height('5%')
        .width('100%')
        .margin('0.5%')
        // .backgroundColor(Color.Grey)

        Row(){
          Text('  驾驶位')
            .fontColor(Color.White)
            .width('10%')
          Toggle({ type: ToggleType.Switch, isOn: false })
            .position({ x: '93%' })
            .onChange((isOn: boolean) => {
              if(isOn) {
                this.workerInstance.postMessageWithSharedSendable({name:'airtest1',open:true})
              }else {
                this.workerInstance.postMessageWithSharedSendable({name:'airtest1',open:false})
              }
            })
        }
        .margin('0.5%')
        .width('98%')
        .height('6%')
        .backgroundColor(0x1f2937)
        .borderRadius('15')

        Row(){
          Text('  副驾驶')
            .fontColor(Color.White)
            .width('10%')
          Toggle({ type: ToggleType.Switch, isOn: false })
            .position({ x: '93%' })
            .onChange((isOn: boolean) => {
              if(isOn) {
                this.workerInstance.postMessageWithSharedSendable({name:'airtest2',open:true})
              }else {
                this.workerInstance.postMessageWithSharedSendable({name:'airtest2',open:false})
              }
            })
        }
        .margin('0.5%')
        .width('98%')
        .height('6%')
        .backgroundColor(0x1f2937)
        .borderRadius('15')

        Row(){
          Text('  自动模式')
            .fontColor(Color.White)
            .width('10%')
          Toggle({ type: ToggleType.Switch, isOn: false })
            .position({ x: '93%' })
            .onChange((isOn: boolean) => {
              if(isOn) {
                this.workerInstance.postMessageWithSharedSendable({name:'airtest3',open:true})
              }else {
                this.workerInstance.postMessageWithSharedSendable({name:'airtest3',open:false})
              }
            })
        }
        .margin('0.5%')
        .width('98%')
        .height('6%')
        .backgroundColor(0x1f2937)
        .borderRadius('15')

        Row(){
          Text('  外循环')
            .fontColor(Color.White)
            .width('10%')
          Toggle({ type: ToggleType.Switch, isOn: false })
            .position({ x: '93%' })
            .onChange((isOn: boolean) => {
              if(isOn) {
                this.workerInstance.postMessageWithSharedSendable({name:'airtest4',open:true})
              }else {
                this.workerInstance.postMessageWithSharedSendable({name:'airtest4',open:false})
              }
            })
        }
        .margin('0.5%')
        .width('98%')
        .height('6%')
        .backgroundColor(0x1f2937)
        .borderRadius('15')

        Row(){
          Text('  后除霜')
            .fontColor(Color.White)
            .width('10%')
          Toggle({ type: ToggleType.Switch, isOn: false })
            .position({ x: '93%' })
            .onChange((isOn: boolean) => {
              if(isOn) {
                this.workerInstance.postMessageWithSharedSendable({name:'airtest5',open:true})
              }else {
                this.workerInstance.postMessageWithSharedSendable({name:'airtest5',open:false})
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
