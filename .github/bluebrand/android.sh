#!/usr/bin/env bash
# BlueBrand Remote للأندرويد: الاسم والأيقونة ومعرّف التطبيق ورابط الاتصال bluebrandremote://ID
# السيرفر والمفتاح العام واسم البرنامج من patch.sh (نفس نسخة الويندوز)
set -euo pipefail
A=flutter/android/app; M=$A/src/main; K=$M/kotlin/com/carriez/flutter_hbb
cp -r .github/bluebrand/android/res/. $M/res/
# معرّف مستقل: يتثبّت جنب RustDesk الأصلي · namespace يبقى زي ما هو عشان أسماء الكلاسات
sed -i 's|applicationId "com.carriez.flutter_hbb"|applicationId "sa.bluebrand.remote"|' $A/build.gradle
sed -i -e 's|android:label="RustDesk"|android:label="BlueBrand Remote"|' -e 's|android:label="RustDesk Input"|android:label="BlueBrand Remote"|' -e 's|android:scheme="rustdesk"|android:scheme="bluebrandremote"|' -e 's|android:roundIcon="@mipmap/ic_launcher"|android:roundIcon="@mipmap/ic_launcher_round"|' $M/AndroidManifest.xml
sed -i 's|RustDesk|BlueBrand Remote|g' $M/res/values/strings.xml
sed -i 's|"RustDesk is Open"|"BlueBrand Remote is Open"|' $K/BootReceiver.kt
sed -i -e 's|DEFAULT_NOTIFY_TITLE = "RustDesk"|DEFAULT_NOTIFY_TITLE = "BlueBrand Remote"|' -e 's|channelName = "RustDesk Service"|channelName = "BlueBrand Remote"|' -e 's|description = "RustDesk Service Channel"|description = "BlueBrand Remote"|' $K/MainService.kt
ok=1; chk(){ grep -q "$1" "$2" || { echo "::error::ما انطبق التعديل: $1 في $2"; ok=0; }; }
chk 'applicationId "sa.bluebrand.remote"' $A/build.gradle; chk 'android:label="BlueBrand Remote"' $M/AndroidManifest.xml; chk 'scheme="bluebrandremote"' $M/AndroidManifest.xml; chk 'BlueBrand Remote' $M/res/values/strings.xml; chk 'DEFAULT_NOTIFY_TITLE = "BlueBrand' $K/MainService.kt
! grep -q '"RustDesk"' $M/AndroidManifest.xml || ok=0
[ $ok = 1 ] && echo "BlueBrand android patch OK"
for d in mdpi hdpi xhdpi xxhdpi xxxhdpi; do for f in ic_launcher ic_launcher_foreground ic_launcher_background ic_launcher_monochrome; do [ -f flutter/android/app/src/main/res/mipmap-$d/$f.png ] || { echo "::error::ناقص mipmap-$d/$f.png"; exit 1; }; done; done
