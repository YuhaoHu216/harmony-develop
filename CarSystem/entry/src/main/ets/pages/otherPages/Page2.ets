@Entry
@Component
export default struct Page2 {
  @State message: string = 'carcontrol';

  controllList: CarControll[] = [
    new CarControll("车门锁定",$r('app.media.Dchemen')),
    new CarControll("车窗控制",$r('app.media.Dchechuang')),
    new CarControll("空调控制",$r('app.media.Dkongtiao')),
    new CarControll("座椅控制",$r('app.media.Dzuoyi')),
  ]
  @Builder
  MyControll(title:string,image:Resource){
    Column(){
      Image(image).width('20').height('20').position({x:'45%',y:'20%'})
      Text(title).fontColor(Color.White).position({x:'34%',y:'60%'})
    }.margin('2%').width('21%').height('70').backgroundColor(0x1f2937).borderRadius('25')
  }

  build() {
    NavDestination(){
      Column(){
        Row(){
          Image($r('app.media.Dyibiaopan')).backgroundColor(0x1f2937).margin('10').width('100%').height('100%')
        }
        .height('30%')

        Row(){
          ForEach(this.controllList,(item:CarControll)=>{
            this.MyControll(item.title,item.image)
          })
        }.height('15%')
        Row(){
          Column(){
            Text("车辆状态").fontColor(Color.White).position({x:'20',y:'0'})
          }//.width('30%').backgroundColor(0x1f2937).borderRadius('25')
          Column(){
            Text("当前车速：75km/h").fontColor(Color.White)//.position({x:'10',y:'10'})
          }.width('46%').backgroundColor(0x1f2937).borderRadius('25').margin('2%')
          Column(){
            Text("剩余油量：80%").fontColor(Color.White)//.position({x:'10',y:'10'})
          }.width('46%').backgroundColor(0x1f2937).borderRadius('25').margin('2%')
        }
        .height('10%').width("100%")
        Row(){
          Column(){
            Text("发动机状态").fontColor(Color.White).fontSize(12).position({x:'15',y:'12'})
            Text("运行中").fontColor(Color.White).fontSize(25).position({x:'15',y:'32'})
            Text("正常").fontColor(Color.Green).position({x:'15',y:'60'})
          }.height('15%').backgroundColor(0x1f2937).margin('2%').width('46%').borderRadius('25')
          Column(){
            Text("胎压检测").fontColor(Color.White).fontSize(12).position({x:'15',y:'12'})
            Text("正常").fontColor(Color.White).fontSize(25).position({x:'15',y:'32'})
            Text("全部正常").fontColor(Color.Green).position({x:'15',y:'60'})
          }.height('15%').backgroundColor(0x1f2937).margin('2%').width('46%').borderRadius('25')
        }
        Row(){
          Text("车辆信息").fontColor(Color.White).position({x:'15',y:'12'}).fontSize(20)
          Image($r('app.media.Dgou')).width('15').height('15').position({x:'15',y:'42'})
          Text("车型：Model X 2023").fontColor(Color.White).position({x:'35',y:'42'}).fontSize(15)
          Image($r('app.media.Dgou')).width('15').height('15').position({x:'15',y:'58'})
          Text("行驶里程：12，345km").fontColor(Color.White).position({x:'35',y:'58'}).fontSize(15)
          Image($r('app.media.Dgou')).width('15').height('15').position({x:'15',y:'74'})
          Text("下次保养：2000km以后").fontColor(Color.White).position({x:'35',y:'74'}).fontSize(15)
          Image($r('app.media.Dgou')).width('15').height('15').position({x:'15',y:'90'})
          Text("车况：良好").fontColor(Color.White).position({x:'35',y:'90'}).fontSize(15)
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


  constructor(title:string,image:Resource){
    this.title=title
    this.image=image
  }
}