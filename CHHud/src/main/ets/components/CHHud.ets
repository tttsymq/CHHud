import { BusinessError } from '@kit.BasicServicesKit';
import { ComponentContent, promptAction, UIContext } from '@kit.ArkUI';
import common from '@ohos.app.ability.common';


interface MessageDialogBuilderParam{
  message:string
  width?:Length
  height?:Length
  borderRadius?:Length
  backgroundColor?:ResourceColor
  textColor?:ResourceColor
  fontSize?:number
  fontWeight?:FontWeight
  borderWidth?:Length
  padding?:Padding | Length
}


@Builder
function MessageDialogBuilder(param:MessageDialogBuilderParam) {
  Column({ space: 10 }) {
    // 菊花 Progress
    LoadingProgress()
      .width(40)
      .height(40)

    Text(param.message)
      .fontSize(param.fontSize)
      .fontWeight(param.fontWeight)
      .fontColor(param.textColor)
  }
  .padding(param.padding)
  .backgroundColor(param.backgroundColor)
  .borderRadius(param.borderRadius)
  .borderWidth(param.borderWidth)
  .width(param.width)
  .height(param.height)
}



export class CHHud{
  private static context = getContext() as common.UIAbilityContext
  private static ctx:UIContext = CHHud.context.windowStage.getMainWindowSync().getUIContext()
  static contentNode: ComponentContent<Object>;
  static options: promptAction.BaseDialogOptions = {
    alignment:DialogAlignment.Center,
    maskColor:Color.Transparent,
    autoCancel:false
  }

  static showMessage(message:string,ctx?:UIContext,options?:promptAction.ShowToastOptions){
    let tmpCtx = CHHud.ctx
    if (ctx){tmpCtx = ctx}
    tmpCtx.getPromptAction().showToast({
      message:message??"",
      alignment:options?.alignment?? Alignment.Center,
      duration:options?.duration?? 2000,
      bottom:options?.bottom,
      showMode:options?.showMode,
      shadow:options?.shadow,
      offset:options?.offset,
      backgroundColor:options?.backgroundColor,
      textColor:options?.textColor,
      backgroundBlurStyle:options?.backgroundBlurStyle
    })
  }

  static setDialogOptions(options: promptAction.BaseDialogOptions){
    CHHud.options = options
  }

  private static setDefaultDialogOptions() {
    CHHud.options = {
      autoCancel: false
    }
  }

  static showLoading(ctx: UIContext,message?:string,options?: promptAction.BaseDialogOptions) {
    CHHud.hideHud()
    CHHud.setDefaultDialogOptions()
    let param:MessageDialogBuilderParam = {
      message:message??"加载中",
      borderRadius:12,
      backgroundColor:Color.White,
      padding:20,
      textColor:Color.Black,
      fontSize:16,
      width:120,
      height:120
    }
    CHHud.contentNode = new ComponentContent(ctx,wrapBuilder(MessageDialogBuilder),param)
    CHHud.ctx = ctx
    let tmpOptions = CHHud.options
    if (options){
      tmpOptions = options
    }

    ctx.getPromptAction().openCustomDialog(CHHud.contentNode,tmpOptions)
      .then(()=>{

      }).catch((error:BusinessError)=>{
      let message = (error as BusinessError).message;
      let code = (error as BusinessError).code;
      console.error(`CloseCustomDialog args error code is ${code}, message is ${message}`);
    })
  }

 static showCustomLoading(ctx:UIContext,builder:WrappedBuilder<[]>){
   CHHud.contentNode = new ComponentContent(ctx,builder)
   CHHud.ctx = ctx
   ctx.getPromptAction().openCustomDialog(CHHud.contentNode,CHHud.options)
     .then(()=>{

     }).catch((error:BusinessError)=>{
     let message = (error as BusinessError).message;
     let code = (error as BusinessError).code;
     console.error(`CloseCustomDialog args error code is ${code}, message is ${message}`);
   })
 }


  static hideHud(){
    if (CHHud.contentNode) {
      CHHud.ctx.getPromptAction().closeCustomDialog(CHHud.contentNode)
        .then(()=>{
        }).catch((error:BusinessError)=>{
        let message = (error as BusinessError).message;
        let code = (error as BusinessError).code;
        console.error(`CloseCustomDialog args error code is ${code}, message is ${message}`);
      })
    }
  }
}


export class CHHudCompontent{
  private static context = getContext() as common.UIAbilityContext
  private static ctx:UIContext = CHHudCompontent.context.windowStage.getMainWindowSync().getUIContext()
  static currentNode:ComponentContent<Object>;
  static contentNodes:Array<ComponentContent<Object>> = Array();
  static options:promptAction.BaseDialogOptions

  static setContext(context:UIContext){
    CHHudCompontent.ctx = context
  }

  static setContentNode(contentNode:ComponentContent<Object>){
    CHHudCompontent.currentNode = contentNode
  }

  static setOptions(options:promptAction.BaseDialogOptions){
    CHHudCompontent.options = options
  }

  private static getOptions(){
    if (!CHHudCompontent.options) {
      CHHudCompontent.options = {
        alignment:DialogAlignment.Center,
        maskColor:Color.Transparent,
        autoCancel:false
      }
    }
  }

  static openDialog(contentNode?:ComponentContent<Object>,options?:promptAction.BaseDialogOptions){
    if (contentNode===null || contentNode === undefined){
      CHHudCompontent.__openDialog(CHHudCompontent.currentNode,options)
    }else {
      CHHudCompontent.contentNodes.push(contentNode)
      CHHudCompontent.__openDialog(contentNode,options)
    }
  }

  static closeDialog(contentNode?:ComponentContent<Object>) {
    if (contentNode === null || contentNode === undefined) {
      CHHudCompontent.__closeDialog(CHHudCompontent.currentNode)
    }else {
      CHHudCompontent.__closeDialog(contentNode)
    }
  }

  private static __openDialog(contentNode:ComponentContent<Object>,options?:promptAction.BaseDialogOptions){
    if (!contentNode) return
    let tmpOptions = options
    if (tmpOptions === null || tmpOptions === undefined){
      CHHudCompontent.getOptions()
      tmpOptions = CHHudCompontent.options
    }
    CHHudCompontent.ctx.getPromptAction().openCustomDialog(contentNode,tmpOptions)
      .then(()=>{
        console.log('打开')
      }).catch((error:BusinessError)=>{
      let message = (error as BusinessError).message;
      let code = (error as BusinessError).code;
      console.error(`OpenCustomDialog args error code is ${code}, message is ${message}`);
    })
  }

  private  static __closeDialog(contentNode:ComponentContent<Object>){
    if (!contentNode) return
    CHHudCompontent.ctx.getPromptAction().closeCustomDialog(contentNode)
      .then(() => {
        console.info('CloseCustomDialog complete.');
      })
      .catch((error: BusinessError) => {
        let message = (error as BusinessError).message;
        let code = (error as BusinessError).code;
        console.error(`CloseCustomDialog args error code is ${code}, message is ${message}`);
      })

  }

  static closeAllDialog(){
    CHHudCompontent.closeDialog(CHHudCompontent.currentNode)
    CHHudCompontent.contentNodes.forEach((node)=>{
      CHHudCompontent.closeDialog(node)
    })
  }

  static updateDialog(options: promptAction.BaseDialogOptions) {
    if (CHHudCompontent.currentNode !== null) {
      CHHudCompontent.ctx.getPromptAction().updateCustomDialog(CHHudCompontent.currentNode, options)
        .then(() => {
          console.info('UpdateCustomDialog complete.');
        })
        .catch((error: BusinessError) => {
          let message = (error as BusinessError).message;
          let code = (error as BusinessError).code;
          console.error(`UpdateCustomDialog args error code is ${code}, message is ${message}`);
        })
    }
  }


}