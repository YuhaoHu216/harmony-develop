import OpenAndCloseModel from "../model/OpenAndCloseModel";
import { OpenAndCloseComponent } from "./OpenAndCloseComponent";
import { LengthUnit } from '@kit.ArkUI'
import { worker } from '@kit.ArkTS'

@Entry
@Component
export struct CarControll {
  @State message: string = '车辆控制';
  @Provide("worker") workerInstance:worker.ThreadWorker = new worker.ThreadWorker("entry/ets/workers/MQTTWorker.ets")

  @State openAndCloses:OpenAndCloseModel[] = [
    new OpenAndCloseModel('充电口',$r('app.media.car_charge_interface'),false),
    new OpenAndCloseModel('加油口',$r('app.media.car_fuel_filler'),false),
    new OpenAndCloseModel('后备箱',$r('app.media.car_trunk'),false),
    new OpenAndCloseModel('车门锁',$r('app.media.car_door_lock'),false),
    new OpenAndCloseModel('后视镜折叠',$r('app.media.car_folding_side_mirrors'),false),
    new OpenAndCloseModel('车窗',$r('app.media.car_window'),false),
  ]


  build() {
    NavDestination() {
      Scroll(){

        Column(){
          //图片
          Image($r('app.media.wenjie_car')).width('100%')

          //操作项列表
          Row() {
            ForEach(this.openAndCloses,(item:OpenAndCloseModel,index)=>{
              OpenAndCloseComponent({openAndCloseModel:item})
            })
          }.justifyContent(FlexAlign.SpaceBetween).width('100%').margin({top:20})

          //智慧场景
          Column(){
            Row(){
              Text('智慧场景').fontColor('#DBD1CE').fontSize(20).fontWeight(700)
            }.justifyContent(FlexAlign.Start).width('100%')
            Flex({wrap:FlexWrap.Wrap,direction:FlexDirection.Row,justifyContent:FlexAlign.SpaceBetween,space:{cross:{value:10,unit:LengthUnit.VP}}}){
              Column({space:10}){
                Text('小憩模式').fontColor('#DBD1CE').fontSize(18).fontWeight(700)
                Text('为你营造熟食的座舱小憩空间').fontColor('#DBD1CE')
              }.width('45%').height(100).borderRadius(20).backgroundColor('#6D6265').justifyContent(FlexAlign.Center).alignItems(HorizontalAlign.Start)
              .padding(20)
              Column({space:10}){
                Text('车内关怀模式').fontColor('#DBD1CE').fontSize(18).fontWeight(700)
                Text('在你上车后，车内空调与屏幕保持开启').fontColor('#DBD1CE')
              }.width('45%').height(100).borderRadius(20).backgroundColor('#6D6265').justifyContent(FlexAlign.Center).alignItems(HorizontalAlign.Start)
              .padding(20)
              Column({space:10}){
                Text('更多场景').fontColor('#DBD1CE').fontSize(18).fontWeight(700)
              }.width('45%').height(100).borderRadius(20).backgroundColor('#6D6265').justifyContent(FlexAlign.Center).alignItems(HorizontalAlign.Start)
              .padding(20)
            }.width('100%').margin(15)
          }.margin(20).width('100%')
        }

      }

    }
    .hideTitleBar(true).padding({left:30,right:30}).backgroundColor("#0A0C10")
  }
}