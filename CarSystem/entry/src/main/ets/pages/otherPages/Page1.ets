import web_webview from '@ohos.web.webview';
import { worker } from '@kit.ArkTS';

@Entry
@Component
export default struct Page1 {
  webviewController: web_webview.WebviewController = new web_webview.WebviewController();
  workerInstance:worker.ThreadWorker = new worker.ThreadWorker('entry/ets/workers/MQTTWorker.ets')

  @State textInputContent: string = '';


  build() {
    NavDestination(){
      Column() {
        Row(){
          TextInput({ placeholder: '请输入你想去的地方',text:this.textInputContent}).backgroundColor(Color.White).width('60%').height('5%').margin('1%').onChange(value => {
            this.textInputContent = value
          })
          Button('导航').width('10%').height('5%').margin('1%').onClick(()=>{
            this.workerInstance.postMessageWithSharedSendable({name:'点击导航键',address:this.textInputContent})
          })
        }

        Row(){
          Column(){
            Column(){
              Row(){
                Image($r('app.media.wether'))
                  .width(60).margin({right:20})
                Image($r('app.media.vscode')).width(60)
              }
              .margin({bottom:15})
              Row(){
                Image($r('app.media.store'))
                  .width(60).margin({right:20})
                Image($r('app.media.ai')).width(60)

              }
            }
            .width(150)
            .height(150)
            .borderRadius(15)
            .margin({bottom:'2%'})
            .backgroundColor('#E6E6E6')
            .padding(5)

            Text('应用').fontColor(Color.White).margin({bottom:'5%'})

            Column(){
              Row(){
                Image($r('app.media.Pycharm'))
                  .width(60).margin({right:20})
                Image($r('app.media.anaconda')).width(60)
              }
              .margin({bottom:15})
              Row(){
                Image($r('app.media.idea'))
                  .width(60).margin({right:20})
                Image($r('app.media.mysql')).width(60)

              }
            }
            .width(150)
            .height(150)
            .borderRadius(15)
            .margin({bottom:'2%'})
            .backgroundColor('#E6E6E6')
            .padding(5)


            Text('应用').fontColor(Color.White).margin({bottom:'5%'})

            Column(){
              Row(){
                Image($r('app.media.photoshop'))
                  .width(60).margin({right:20})
                Image($r('app.media.steam')).width(60)
              }
              .margin({bottom:15})
              Row(){
                Image($r('app.media.kugou'))
                  .width(60).margin({right:20})
                Image($r('app.media.gaodemap')).width(60)

              }
            }
            .width(150)
            .height(150)
            .borderRadius(15)
            .margin({bottom:'2%'})
            .backgroundColor('#E6E6E6')
            .padding(5)


            Text('应用').fontColor(Color.White).margin({bottom:'5%'})

          }.width(200)
          .height('100%')
          .backgroundColor('#111827')
          // 组件创建时，通过$rawfile加载本地文件map.html
          Web({ src: $rawfile("gaodemap.html"), controller: this.webviewController }).height('100%')
        }

      }
    }
    .backgroundColor('#111827')
    .hideTitleBar(true)

  }
}
