import {CHHud, CHHudCompontent} from "@ch/chhud"
import { ComponentContent, promptAction,typeNode } from "@kit.ArkUI";
// import {CustPage} from './CustPage'

@Builder
function customBuilder(){
  Column(){
    Row(){
      Text('标题1')
    }
    Row(){
      Text('按钮1')
      Text('按钮2')
    }
    .margin({top:30})
    .justifyContent(FlexAlign.SpaceAround)
  }.width('60%')
  .height('20%')
  .backgroundColor('#EFFFEF')
  .justifyContent(FlexAlign.SpaceEvenly)
}

@Builder
function customBuilder2(){
  Column(){
    Row(){
      Text('标题2')
    }
    Row(){
      Text('按钮1')
      Text('按钮2')
        .onClick(()=>{
          CHHudCompontent.closeAllDialog()
        })
    }.margin({top:30})
    .justifyContent(FlexAlign.SpaceAround)
  }.width('60%')
  .height('20%')
  .backgroundColor('#EFFFEF')
  .justifyContent(FlexAlign.SpaceEvenly)
}

@Entry
@Component
struct Index {
  @State message: string = 'Hello World';

  build() {
    Column(){
      Text('弹框1')
        .height('60')
        .margin({'top':60})
        .width(120)
        .textAlign(TextAlign.Center)
        .fontColor(Color.White)
        .backgroundColor('#2258EA')
        .margin({ top: 25, left: 5, right: 5, bottom: 5 })
        .borderRadius(8)
        .onClick(()=>{
          let compontent = new ComponentContent(this.getUIContext(),wrapBuilder(customBuilder) as WrappedBuilder<[]>)
          CHHudCompontent.openDialog(compontent)
          CustomDialogController
          let options:promptAction.BaseDialogOptions = {
            alignment:DialogAlignment.Bottom,
            maskColor:Color.Transparent,
            autoCancel:true
          }
          let compontent1 = new ComponentContent(this.getUIContext(),wrapBuilder(customBuilder2) as WrappedBuilder<[]>)
          CHHudCompontent.openDialog(compontent1,options)
        })

      Text('弹框2')
        .height('60')
        .margin({'top':60})
        .textAlign(TextAlign.Center)
        .fontColor(Color.White)
        .width(120)
        .backgroundColor('#2258EA')
        .margin({ top: 25, left: 5, right: 5, bottom: 5 })
        .borderRadius(8)
        .onClick(()=>{
          let compontent = new ComponentContent(this.getUIContext(),wrapBuilder(customBuilder2) as WrappedBuilder<[]>)
          CHHudCompontent.openDialog(compontent)
        })

      Text('toast')
        .height('60')
        .margin({'top':60})
        .textAlign(TextAlign.Center)
        .fontColor(Color.White)
        .width(120)
        .backgroundColor('#2258EA')
        .margin({ top: 25, left: 5, right: 5, bottom: 5 })
        .borderRadius(8)
        .onClick(()=>{
          CHHud.showLoading(this.getUIContext())
          setTimeout(()=>{
            CHHud.hideHud()
          },2000)
        })
    }
    .justifyContent(FlexAlign.Start)
    .height('100%')
    .width('100%')
  }
}