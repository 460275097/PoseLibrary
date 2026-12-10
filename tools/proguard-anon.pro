# ============================================================
# 匿名化混淆规则（R8 / ProGuard 通用）
# 目标：产物里不留类名、源码文件名、调试符号、构建机路径
# ============================================================

# 混淆所有非组件类，并把混淆后的类集中到一个无名包，避免暴露业务结构
-repackageclasses ''
-allowaccessmodification
-overloadaggressively

# 源码文件名统一改写成 SourceFile，且不保留行号表
-renamesourcefileattribute SourceFile
-keepattributes Exceptions,InnerClasses,EnclosingMethod,Signature

# Android 组件必须按原名保留（清单里写死了类名），但这些名字本身不含个人信息
-keep class com.poselib.app.App { *; }
-keep class com.poselib.app.CategoryActivity { *; }
-keep class com.poselib.app.GridActivity { *; }
-keep class com.poselib.app.ViewerActivity { *; }
-keep class com.poselib.app.SearchActivity { *; }
-keep class com.poselib.app.StatsActivity { *; }
-keep class com.poselib.app.TipsActivity { *; }
-keep class com.poselib.app.ShootTipsActivity { *; }
-keep class com.poselib.app.AboutActivity { *; }
-keep class com.poselib.app.FeedbackActivity { *; }
-keep class com.poselib.app.AdminActivity { *; }
-keep class com.poselib.app.ShareProvider { *; }
-keep class com.poselib.app.BaseActivity { *; }

# 组件构造函数与生命周期回调不能被裁掉或改名
-keepclassmembers class * extends android.app.Activity {
    public <init>(...);
}
-keepclassmembers class * extends android.content.ContentProvider {
    public <init>(...);
}

# 不生成映射文件以外的构建机信息
-dontnote **
-dontwarn **
