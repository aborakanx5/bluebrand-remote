#!/usr/bin/env bash
# BlueBrand Remote — نسخة بلوبراند من RustDesk (AGPL-3.0، الكود في هذا المستودع العام)
# يدمج سيرفرنا الخاص ومفتاحه العام واسم البرنامج داخل الكود قبل البناء.
# الاسم بدون مسافة لأن خدمة ويندوز تنشأ بأمر `sc create {app_name}` بدون علامات تنصيص.
set -euo pipefail
C=libs/hbb_common/src/config.rs
SERVER='138.197.186.182'
KEY='Gx1duQ0gAxYXwBLooPWvbXSKixgzubz7FgCZNeb4IeY='
NAME='BlueBrandRemote'
sed -i "s|pub const RENDEZVOUS_SERVERS: &\[&str\] = &\[\"[^\"]*\"\];|pub const RENDEZVOUS_SERVERS: \&[\&str] = \&[\"$SERVER\"];|" "$C"
sed -i "s|pub const RS_PUB_KEY: &str = \"[^\"]*\";|pub const RS_PUB_KEY: \&str = \"$KEY\";|" "$C"
sed -i "s|pub static ref APP_NAME: RwLock<String> = RwLock::new(\"RustDesk\".to_owned());|pub static ref APP_NAME: RwLock<String> = RwLock::new(\"$NAME\".to_owned());|" "$C"
grep -n "RENDEZVOUS_SERVERS: \|RS_PUB_KEY: \|static ref APP_NAME" "$C"
grep -q "\&\[\"$SERVER\"\]" "$C" && grep -q "\"$KEY\"" "$C" && grep -q "new(\"$NAME\"" "$C" || { echo "::error::BlueBrand patch did not apply"; exit 1; }
echo "BlueBrand patch OK"
