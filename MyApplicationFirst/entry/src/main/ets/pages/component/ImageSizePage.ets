@Entry
@Component
struct ImageSizePage {
  @State message: string = 'Hello World';

  build() {
    Column() {
      // 1.属性方法 参数为px与vp
      Row({space:20}){
        //单位是px
        Column(){
          Image($r('app.media.a'))
            .width('450px')
            .height('450px')

          Text('宽度:450px')
        }

        //单位是vp
        Column(){
          Image($r('app.media.a'))
            .width('150vp')
            .height('150vp')

          Text('宽度:150vp')
        }
      }

      // 2.属性方法 参数number,默认vp为单位
      Row({space:20}){
        //单位是px
        Column(){
          Image($r('app.media.a'))
            .width(150)
            .height(150)

          Text('宽度:150')
        }
      }

      //3.属性方法 参数为Resource类型,读取integer.json文件
      Row({space:20}){
        //单位是px
        Column(){
          Image($r('app.media.a'))
            .width($r('app.integer.width'))
            .height($r('app.integer.height'))

          Text('宽度:150')
        }
      }

    }
    .height('100%')
    .width('100%')
  }
}