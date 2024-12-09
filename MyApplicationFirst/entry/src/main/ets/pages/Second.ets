import { router } from '@kit.ArkUI';

@Entry
@Component
struct Page {
  @State message: string = 'Hello Second';

  build() {
    RelativeContainer() {
      Text(this.message)
        .id('PageHelloWorld')
        .fontSize(50)
        .fontWeight(FontWeight.Bold)
        .alignRules({
          center: { anchor: '__container__', align: VerticalAlign.Center },
          middle: { anchor: '__container__', align: HorizontalAlign.Center }
        })

      Button(){
        Text('我要回去')
          .fontSize(39)
          .fontWeight(40)
      }.type(ButtonType.Capsule)
      .margin({top:20})
      .backgroundColor('#0fc')
      .width('48%')
      .height('10%')
      .onClick(()=>
      // router.pushUrl({url:'pages/Index'}))
      router.back())
    }
    .height('100%')
    .width('100%')
  }
}