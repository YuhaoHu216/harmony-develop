import { Font } from '@ohos.arkui.UIContext';

@Entry
@Component
struct ConditionPage {
  @State isSuc:boolean=true;

  build() {
     Column(){
        if(this.isSuc){
          Text('表白成功')
            .fontSize(50)
            .fontWeight(FontWeight.Bold)
        }else {
          Text('继续努力')
            .fontSize(50)
            .fontWeight(FontWeight.Bold)
        }

        Button('表白')
          .backgroundColor(Color.Blue)
          .onClick(()=>{
            this.isSuc = !this.isSuc;
          })
   }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }
}