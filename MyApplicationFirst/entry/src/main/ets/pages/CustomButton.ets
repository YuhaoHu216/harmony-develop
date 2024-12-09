@Entry
//自定义组件
@Component
export struct CustomButton {
  text:String = 'close' //接收参数
  color:Color = Color.Blue
  build(){
    Button(this.text.toString())
      .backgroundColor(this.color)
  }
}
