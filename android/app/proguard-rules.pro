# Keep Razorpay classes
-keep class com.razorpay.** { *; }

# Keep Proguard annotations (required by Razorpay)
-keep class proguard.annotation.Keep { *; }
-keep class proguard.annotation.KeepClassMembers { *; }
