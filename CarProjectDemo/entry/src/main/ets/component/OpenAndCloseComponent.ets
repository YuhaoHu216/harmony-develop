import OpenAndCloseModel from '../model/OpenAndCloseModel'
import { worker } from '@kit.ArkTS'

@Component
@Preview
export struct OpenAndCloseComponent {

  @ObjectLink openAndCloseModel:OpenAndCloseModel

  @Consume("worker") workerInstance:worker.ThreadWorker
  @Styles
  openAndCloseStyle(){
    .width(100).borderRadius(10).height(100)
  }

  build(){
    Column() {
      Image(this.openAndCloseModel.icon).width(30).height(30).fillColor(this.openAndCloseModel.open ?'#52473F' : '#DBD1CE')
      Text(this.openAndCloseModel.name).fontSize(15).margin({top: 10}).fontColor(this.openAndCloseModel.open ? '#544941' : '#DBD1CE')
    }.backgroundColor(this.openAndCloseModel.open ? '#CFC4BC' : '#6D6265').onClick(() => {
      this.openAndCloseModel.open = !this.openAndCloseModel.open
      this.workerInstance.postMessage({name:this.openAndCloseModel.name,open:this.openAndCloseModel.open})
    }).openAndCloseStyle().justifyContent(FlexAlign.Center)
  }
}