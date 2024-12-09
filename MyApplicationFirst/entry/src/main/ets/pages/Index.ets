import { router } from '@kit.ArkUI';

@Entry
@Component
struct Index {
  @State message: string = '汉化都搞没了，不愧是华为都不需要汉化';

  build() {
    RelativeContainer() {
      Text(this.message)
        .id('HelloWorld')
        .fontSize(50)
        .fontWeight(FontWeight.Bold)
        .alignRules({
          center: { anchor: '__container__', align: VerticalAlign.Center },
          middle: { anchor: '__container__', align: HorizontalAlign.Center }
        })

      Button('点我一下').width(100)
        .height(80)
        .onClick(()=>{
          this.message='666'
          router.pushUrl({url:'pages/Page'})
        })

    }
    .height('100%')
    .width('100%')
  }
}