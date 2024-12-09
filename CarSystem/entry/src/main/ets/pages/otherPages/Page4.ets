import { worker } from "@kit.ArkTS";
@Entry
@Component
export default struct Page4 {
  @State message: string = 'Light';
  workerInstance:worker.ThreadWorker = new worker.ThreadWorker('entry/ets/workers/MQTTWorker.ets')

  controllList:LightControll[] = [
    new LightControll("电池状态",$r('app.media.charger')),
    new LightControll("充电控制",$r('app.media.dian')),
    new LightControll("定时充电",$r('app.media.time')),
    new LightControll("能源统计",$r('app.media.tongji')),

  ]


  @Builder
  MyControll(img:Resource,title:string){
    Toggle({type: ToggleType.Button,isOn:true}){
      Column(){
        Image(img)
          .width('9%')
          .margin('10')
          .fillColor(Color.White)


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
      this.workerInstance.postMessageWithSharedSendable({name:'chargetest',open:true})
    })
  }


  build() {
    NavDestination(){
      Column(){
        //汽车图片
        Row(){
          Image($r('app.media.charge'))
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
          Text('充电功率调节')
            .fontColor(Color.White)
            .position({ x: '10',y: '40%' })
        }
        .height('5%')
        .width('100%')
        .margin('0.5%')
        // .backgroundColor(Color.Grey)

        Row(){
          Text('  交流充电')
            .fontColor(Color.White)
            .width('10%')
          Text('  7.4KW')
            .fontColor(Color.White)

            .position({ x: '90%' })
        }
        .margin('0.5%')
        .width('98%')
        .height('4%')
        .backgroundColor(0x1f2937)
        .borderRadius('15')

        Row(){
          Text('  直流快充')
            .fontColor(Color.White)
            .width('10%')
          Text('  150KW')
            .fontColor(Color.White)
            .position({ x: '90%' })
        }
        .margin('0.5%')
        .width('98%')
        .height('4%')
        .backgroundColor(0x1f2937)
        .borderRadius('15')

        Row(){
          Text('  智能充电')
            .fontColor(Color.White)
            .width('10%')
          Toggle({ type: ToggleType.Switch, isOn: false })
            .position({ x: '93%' })
            .onChange((isOn: boolean) => {
              if(isOn) {
                this.workerInstance.postMessageWithSharedSendable({name:'chargetest1',open:true})
              }else {
                this.workerInstance.postMessageWithSharedSendable({name:'chargetest1',open:false})
              }
            })
        }
        .margin('2%')
        .width('98%')
        .height('6%')
        .backgroundColor(0x1f2937)
        .borderRadius('15')

        Row(){
          Text('  低价时段充电')
            .fontColor(Color.White)
            .width('15%')
          Toggle({ type: ToggleType.Switch, isOn: false })
            .position({ x: '93%' })
            .onChange((isOn: boolean) => {
              if(isOn) {
                this.workerInstance.postMessageWithSharedSendable({name:'chargetest2',open:true})
              }else {
                this.workerInstance.postMessageWithSharedSendable({name:'chargetest2',open:false})
              }
            })
        }
        .margin('2%')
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
