
import TabModel from '../model/IndexTabModel'
@Component
@Preview
export struct TabItem {

  @ObjectLink tabModel:TabModel

  build(){
      Row() {
        Image(this.tabModel.icon).margin({left: 10, right: 10}).width(30).height(30)
        Text(this.tabModel.name).width(200).fontColor('#E0D5CF').fontSize(20).fontWeight(600)
      }.justifyContent(FlexAlign.Start).height(50).borderRadius(25).backgroundColor(this.tabModel.active ? Color.Gray : "#0A0C10")

  }
}