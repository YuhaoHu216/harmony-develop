@Entry
@Component
  //循环控制
struct LoopPage {
  @State likes: string [] = ['唱', "跳", 'rap', '篮球'];
  @State choose: string = ""; //注意string是小写

  build() {
    Row() {
      Column() {
        Text('你喜欢的是:' + this.choose)
        ForEach(this.likes, (item:string) => {
          Button(item)
            .height(45)
            .width(200)
            .margin(10)
            .onClick(() => {
              this.choose = item
            })
        })
      }
      .width('100%')
      .height('100%')
    }
  }
}