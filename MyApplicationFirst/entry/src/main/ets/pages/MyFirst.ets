import { router } from '@kit.ArkUI'
import { CustomButton } from './CustomButton'

// import { Button } from '@ohos.multimodalInput.mouseEvent'  你他妈是哪里来的语句

@Entry
@Component
export default struct MyFirst {
  @State isSwitch:boolean=false
  @State yanse: string='#D6C5E9'


  build() {
    Column({space:45}) {

      if(this.isSwitch){
        //图片路径不要有中文，也可以放media和rawfile里。看官方文档
        Image('assets/sikao.png')
          .alt('图片显示了')
          // .backgroundColor('black')
          // \(^o^)/
          .height(200)
          .width(200)

        //日向的收藏
        Button({type:ButtonType.Capsule,stateEffect:false}){
          Image('assets/maos.png').width(30).height(30)
        }.backgroundColor('#FFE3A4')


      }else {
        Image('assets/mao.png')
          // .backgroundColor('red')
          .height(200)
          .width(200)

        //喵帕斯的收藏
        Button({type:ButtonType.Capsule,stateEffect:true}){
          Image('assets/ris.png').width(30).height(30)
        }.backgroundColor('#D6C5E9')
      }

      Row(){
        Button('喵帕斯 宮内 れんげ')
          .onClick(()=>{
            this.isSwitch=false;
            this.yanse='#D6C5E9'
          })

        Button('日向夏帆ひなた かほ')
        // CustomButton({text:'夏帆',color:Color.Red})
          .onClick(()=>{
            this.isSwitch=true
            this.yanse='#FFE3A4'
          })
          .height(40)

      }
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Start)
    .backgroundColor(this.yanse)
  }
}

// //自定义组件
// @Component
// struct CustomButton {
//   text:String = 'close' //接收参数
//   color:Color = Color.Blue
//   build(){
//     Button(this.text.toString())
//       .backgroundColor(this.color)
//   }
// }