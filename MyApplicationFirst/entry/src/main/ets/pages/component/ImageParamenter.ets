@Entry
@Component
struct ImageParamenter {
  @State message: string = 'Hello World';

  build() {
    Column() {
      //1.string类型
      //本地图片位于ets目录下
      Image('assets/mao.png')
        .width(150)
        .height(150)

      //网络图片
      Image('https://hyhstudy.oss-cn-beijing.aliyuncs.com/a4dc73dc-82ab-44b2-9f46-0d62d3deb3d1.jpg')
        .width(150)
        .height(150)

      //2.resource类型
      //本地图片位于resource/*/media目录
      Image($r('app.media.a'))
        .width(150)
        .height(150)

      //本地图片位于resuorce/rawfile
      Image($rawfile('b.png'))
        .width(150)
        .height(150)

    }
    .height('100%')
    .width('100%')
  }
}