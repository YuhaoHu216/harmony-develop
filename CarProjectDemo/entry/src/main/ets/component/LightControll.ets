@Entry
@Component
export struct LightControll {
  @State message: string = '灯光';

  build() {
    NavDestination() {
      Text(this.message)
        .id('LightControllHelloWorld')
        .fontSize(50)
        .fontWeight(FontWeight.Bold)
        .alignRules({
          center: { anchor: '__container__', align: VerticalAlign.Center },
          middle: { anchor: '__container__', align: HorizontalAlign.Center }
        })
    }
    .height('100%')
    .width('100%')
  }
}