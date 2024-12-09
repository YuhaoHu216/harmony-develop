import { worker } from "@kit.ArkTS";
@Entry
@Component
export default struct Light {
  @State message: string = 'Light';
  workerInstance:worker.ThreadWorker = new worker.ThreadWorker('entry/ets/workers/MQTTWorker.ets')

  controllList:LightControll[] = [
    new LightControll("开启/关闭",$r('app.media.kaiguan')),
    new LightControll("温度调节",$r('app.media.temp')),
    new LightControll("风速控制",$r('app.media.wind')),
    new LightControll("定时设置",$r('app.media.time')),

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
      this.workerInstance.postMessageWithSharedSendable({name:'supairtest',open:true})
    })
  }


  build() {
    NavDestination(){
      Column(){
        //汽车图片
        Row(){
          Image($r('app.media.supAir'))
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
          Text('空调设置')
            .fontColor(Color.White)
            .position({ x: '10',y: '40%' })
        }
        .height('5%')
        .width('100%')
        .margin('0.5%')
        // .backgroundColor(Color.Grey)

        Row(){
          Text('  温度设置')
            .fontColor(Color.White)
            .width('10%')
          Text('  24℃')
            .fontColor(Color.White)

            .position({ x: '92%' })
        }
        .margin('0.5%')
        .width('98%')
        .height('4%')
        .backgroundColor(0x1f2937)
        .borderRadius('15')

        Row(){
          Text('  风速设置')
            .fontColor(Color.White)
            .width('10%')
          Text('  3档')
            .fontColor(Color.White)
            .position({ x: '92%' })
        }
        .margin('0.5%')
        .width('98%')
        .height('4%')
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
                this.workerInstance.postMessageWithSharedSendable({name:'supairtest',open:true})
              }else {
                this.workerInstance.postMessageWithSharedSendable({name:'supairtest',open:false})
              }
            })
        }
        .margin('1.5%')
        .width('98%')
        .height('6%')
        .backgroundColor(0x1f2937)
        .borderRadius('15')

        Row(){
          Text('  循环模式')
            .fontColor(Color.White)
            .width('10%')
          Toggle({ type: ToggleType.Switch, isOn: false })
            .position({ x: '93%' })
            .onChange((isOn: boolean) => {
              if(isOn) {
                this.workerInstance.postMessageWithSharedSendable({name:'supairtest2',open:true})
              }else {
                this.workerInstance.postMessageWithSharedSendable({name:'supairtest2',open:false})
              }
            })
        }
        .margin('1.5%')
        .width('98%')
        .height('6%')
        .backgroundColor(0x1f2937)
        .borderRadius('15')

        Row(){
          Text('  座椅通风')
            .fontColor(Color.White)
            .width('10%')
          Toggle({ type: ToggleType.Switch, isOn: false })
            .position({ x: '93%' })
            .onChange((isOn: boolean) => {
              if(isOn) {
                this.workerInstance.postMessageWithSharedSendable({name:'supairtest3',open:true})
              }else {
                this.workerInstance.postMessageWithSharedSendable({name:'supairtest3',open:false})
              }
            })
        }
        .margin('1.5%')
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

class LightControll{  //复合数据类型
  title:string
  image:Resource


  constructor(title:string,image:Resource){
    this.title = title
    this.image = image

  }
}
