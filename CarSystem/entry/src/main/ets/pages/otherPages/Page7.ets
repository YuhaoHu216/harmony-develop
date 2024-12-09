import { worker } from "@kit.ArkTS";

@Entry
@Component
export default struct Page7 {
  @State message: string = 'carcondition';

  workerInstance:worker.ThreadWorker=new worker.ThreadWorker('entry/ets/workers/MQTTWorker.ets')
  //@ObjectLink carcontrol: CarControll
  @State controllList: CarControll[] = [
    new CarControll("电池状态",$r('app.media.Ddianchi'), false),
    new CarControll("胎压检测",$r('app.media.Dtaiya'), false),
    new CarControll("机油状态",$r('app.media.Djiyou'), false),
    new CarControll("维修记录",$r('app.media.Dweixiu'), false),
  ]
  @Builder
  MyControll(item: CarControll){
    Column(){
      Image(item.image).width('20').height('20').position({x:'45%',y:'20%'})
      Text(item.title).fontColor(Color.White).position({x:'34%',y:'60%'})
    }.margin('2%').width('21%').height('70').backgroundColor(item.open ? 0x6d6266 : 0x1f2937).borderRadius('25').onClick(() => {
      item.open = !item.open
      this.workerInstance.postMessageWithSharedSendable({ name: 'Dtest', open: true })
    })
  }

  build() {
    NavDestination(){
      Column(){
        Row(){
          Image($r('app.media.Dyibiaopan2')).backgroundColor(0x1f2937).margin('10').width('100%').height('100%')
        }
        .height('30%')

        Row(){
          ForEach(this.controllList,(item:CarControll)=>{
            this.MyControll(item)
          })
        }.height('15%')
        Row(){
          Column(){
            Text("系统状态").fontColor(Color.White).position({x:'20',y:'0'})
          }//.width('30%').backgroundColor(0x1f2937).borderRadius('25')
          Column(){
            Text("系统总里程：68，521km").fontColor(Color.White)//.position({x:'10',y:'10'})
          }.width('46%').backgroundColor(0x1f2937).borderRadius('25').margin('2%')
          Column(){
            Text("下次保养里程：1，479km").fontColor(Color.White)//.position({x:'10',y:'10'})
          }.width('46%').backgroundColor(0x1f2937).borderRadius('25').margin('2%')
        }
        .height('10%').width("100%")
        Row(){
          Column(){
            Text("发动机温度").fontColor(Color.White).fontSize(12).position({x:'15',y:'12'})
            Text("87℃").fontColor(Color.White).fontSize(25).position({x:'15',y:'32'})
            Text("正常").fontColor(Color.Green).position({x:'15',y:'60'})
          }.height('15%').backgroundColor(0x1f2937).margin('2%').width('46%').borderRadius('25')
          Column(){
            Text("机油压力").fontColor(Color.White).fontSize(12).position({x:'15',y:'12'})
            Text("5.2bar").fontColor(Color.White).fontSize(25).position({x:'15',y:'32'})
            Text("正常").fontColor(Color.Green).position({x:'15',y:'60'})
          }.height('15%').backgroundColor(0x1f2937).margin('2%').width('46%').borderRadius('25')
        }
        Row(){
          Text("诊断信息").fontColor(Color.White).position({x:'15',y:'12'}).fontSize(20)
          Image($r('app.media.Dgou')).width('15').height('15').position({x:'15',y:'42'})
          Text("制动系统正常").fontColor(Color.White).position({x:'35',y:'42'}).fontSize(15)
          Image($r('app.media.Dgou')).width('15').height('15').position({x:'15',y:'58'})
          Text("发动机运行正常").fontColor(Color.White).position({x:'35',y:'58'}).fontSize(15)
          Image($r('app.media.Djinggao')).width('15').height('15').position({x:'15',y:'74'})
          Text("建议检查空气滤芯").fontColor(Color.White).position({x:'35',y:'74'}).fontSize(15)
          Image($r('app.media.Dgou')).width('15').height('15').position({x:'15',y:'90'})
          Text("变速箱工作正常").fontColor(Color.White).position({x:'35',y:'90'}).fontSize(15)
        }.height('20%').backgroundColor(0x1f2937).width('96%').borderRadius('25').margin('2%')
      }
      .width('100%')
    }
    .backgroundColor('#111827')
    .hideTitleBar(true)


  }
}

class CarControll{
  title:string
  image:Resource
  open: boolean

  constructor(title:string,image:Resource, open: boolean){
    this.title=title
    this.image=image
    this.open = open
  }
}