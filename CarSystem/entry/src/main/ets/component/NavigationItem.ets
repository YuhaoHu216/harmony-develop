import NavigationItemModel from '../model/NavigationItemModel'
@Component

export struct NavigationItem{
  @ObjectLink navigationItemModel:NavigationItemModel

  build() {
    Column(){
      Image(this.navigationItemModel.icon).margin({left: 10, right: 10}).width(30).height(30)
      Text(this.navigationItemModel.name).width(40).fontColor('#E0D5CF').fontSize(15).fontWeight(500).margin({left:20,right:10})
    }
    .justifyContent(FlexAlign.Start)
    .height(30)
    .borderRadius(10)
    .backgroundColor(this.navigationItemModel.active ? Color.White : "#1F2937")
    .margin({top: 1, bottom: 1})
  }


}