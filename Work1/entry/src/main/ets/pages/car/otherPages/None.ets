@Entry
@Component
export default struct None {
  @State message: string = '功能未完善，敬请期待';

  build() {
    RelativeContainer() {
      Text(this.message)
        .id('NodeHelloWorld')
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