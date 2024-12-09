import { worker } from "@kit.ArkTS";

@Entry
@Component
export default struct showpage {
  @State message: string = 'showpage';

  workerInstance:worker.ThreadWorker=new worker.ThreadWorker('entry/ets/workers/MQTTWorker.ets')
  //@ObjectLink carcontrol: CarControll
  controllList: CarControll[] = [
    new CarControll("显示亮度",$r('app.media.Dliangdu'), false),
    new CarControll("主题颜色",$r('app.media.Dyanse'), false),
    new CarControll("字体大小",$r('app.media.Dziti'), false),
    new CarControll("对比度",$r('app.media.Dduibidu'), false),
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
          Image($r('app.media.Dchezaipingban')).backgroundColor(0x1f2937).margin('10').width('100%').height('100%')
        }
        .height('30%')

        Row(){
          ForEach(this.controllList,(item:CarControll)=>{
            this.MyControll(item)
          })
        }.height('15%')
        Row(){
          Column(){
            Text("显示设置").fontColor(Color.White).position({x:'20',y:'0'})
          }//.width('30%').backgroundColor(0x1f2937).borderRadius('25')
          Column(){
            Text("屏幕亮度：75%").fontColor(Color.White)//.position({x:'10',y:'10'})
          }.width('46%').backgroundColor(0x1f2937).borderRadius('25').margin('2%')
          Column(){
            Text("屏幕对比度：80%").fontColor(Color.White)//.position({x:'10',y:'10'})
          }.width('46%').backgroundColor(0x1f2937).borderRadius('25').margin('2%')
        }
        .height('10%').width("100%")
        Row(){
          Column(){
            Text("自动亮度调节").fontColor(Color.White).fontSize(12).position({x:'15',y:'12'})
            Text("开启").fontColor(Color.White).fontSize(25).position({x:'15',y:'32'})
            Text("已激活").fontColor(Color.Green).position({x:'15',y:'60'})
          }.height('15%').backgroundColor(0x1f2937).margin('2%').width('46%').borderRadius('25')
          Column(){
            Text("护眼模式").fontColor(Color.White).fontSize(12).position({x:'15',y:'12'})
            Text("关闭").fontColor(Color.White).fontSize(25).position({x:'15',y:'32'})
            Text("未启用").fontColor(Color.Green).position({x:'15',y:'60'})
          }.height('15%').backgroundColor(0x1f2937).margin('2%').width('46%').borderRadius('25')
        }
        Row(){
          Text("显示信息").fontColor(Color.White).position({x:'15',y:'12'}).fontSize(20)
          Image($r('app.media.Dgou')).width('15').height('15').position({x:'15',y:'42'})
          Text("显示分辨率：1920x1080").fontColor(Color.White).position({x:'35',y:'42'}).fontSize(15)
          Image($r('app.media.Dgou')).width('15').height('15').position({x:'15',y:'58'})
          Text("刷新率：60Hz").fontColor(Color.White).position({x:'35',y:'58'}).fontSize(15)
          Image($r('app.media.Djinggao')).width('15').height('15').position({x:'15',y:'74'})
          Text("色彩模式：sRGB").fontColor(Color.White).position({x:'35',y:'74'}).fontSize(15)
          Image($r('app.media.Dgou')).width('15').height('15').position({x:'15',y:'90'})
          Text("显示方向：横向").fontColor(Color.White).position({x:'35',y:'90'}).fontSize(15)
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
  open:boolean

  constructor(title:string,image:Resource, open: boolean){
    this.title=title
    this.image=image
    this.open = open
  }
}