# ShanYanSDK

## 简介与推荐
提供自定义hud信息及弹框组件


## 安装
> ohpm install @ch/chhud


## 使用

**Toast**
```typescript
CHHUD.showMessage(this.getUIContext,'toast')
```

**Loading**
```typescript
CHHUD.showLoading(this.getUIContext,'请求中。。。')
```

**自定义Loading**
```typescript
@builder
function customBuilder(){
  Column(){
    Text('自定义Loading')
  }
}  
CHHUD.showCustomLoading(this.getUIContext,customBuilder)
```
**Loading移除**
```typescript
CHHUD.hideHud()
```

**自定义弹窗页面**
```typescript
let compontent = new ComponentContent(this.getUIContext(),wrapBuilder(customBuilder) as WrappedBuilder<[]>)
CHHudCompontent.openDialog(compontent)
```

**自定义弹窗页面移除**
```typescript
//关闭默认的
CHHudCompontent.closeDialog()
  
//关闭所有的弹窗
CHHudCompontent.closeAllDialog()
```










