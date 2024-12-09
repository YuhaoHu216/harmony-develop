
import { worker, MessageEvents, ErrorEvent } from '@kit.ArkTS';
import { MqttMessage, MqttResponse } from '@ohos/mqtt';
import { MQTT } from '../util/MQTT';
import { promptAction } from '@kit.ArkUI';

@Entry
@Component
struct MQTTPage {
  @State message: string = 'Hello World11111';

  workerInstance?:worker.ThreadWorker = new worker.ThreadWorker("entry/ets/workers/MQTTWorker.ets")

  aboutToAppear() {
    this.workerInstance!.onmessage = (e:MessageEvents)=>{
      console.log("message",JSON.stringify(e.data))
    }
  }

  aboutToDisappear(): void {
    this.workerInstance?.postMessage("close")
    this.workerInstance?.terminate()
  }
  build() {
    Column() {
      TextArea({text:$$this.message})
      Button("发送").onClick((event: ClickEvent) => {
        this.workerInstance?.postMessage(this.message)
      })
      Button("关闭").onClick((event: ClickEvent) => {
        this.workerInstance?.postMessage("close")
        this.workerInstance?.terminate()
      })
    }
    .height('100%')
    .width('100%')
  }
}