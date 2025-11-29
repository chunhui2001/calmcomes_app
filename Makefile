### 当前 Makefile 文件物理路径
ROOT_DIR:=$(shell dirname $(realpath $(firstword $(MAKEFILE_LIST))))

fix:
	dart fix --apply
ios:
	flutter create --platforms=ios .

run:
	#flutter run -d chrome
	flutter run --debug

get:
	flutter pub get

update: get
	flutter pub outdated

upgrade:
	flutter pub upgrade --major-versions

add:
	flutter pub add $(name)

build_runner:
	flutter pub run build_runner build --delete-conflicting-outputs

install_pod:
	#cd ios && pod init && pod install --repo-update && cd ..
	flutter pub get && cd ios && pod install --repo-update && cd ..

repod:
	flutter clean
	flutter pub get
	rm -rf ios/Pods ios/Podfile.lock ~/Library/Developer/Xcode/DerivedData
	cd ios && pod install --repo-update && cd ..

list_posd:
	pod list

build1:
	cd $(ROOT_DIR)/android && flutter build apk --config-only && cd $(ROOT_DIR)

build2:
	cd $(ROOT_DIR)/android && ./gradlew clean build && cd $(ROOT_DIR)

clear:
	flutter clean && flutter build ios

lsof:
	# 查看指定端口是否被占用
	# lsof -i :9100
	# 查看本机占用的所有端口
	lsof -iTCP -sTCP:LISTEN -P -n

gen_icon:
	flutter pub run flutter_launcher_icons:main

setBundleId:
	rename setBundleId --targets android,ios --value "dev.flt.calmcomes.app"

get_bundle_id:
	rename getBundleId --targets android,ios

set_app_name:
	rename setAppName --targets ios,android --value "Calmcomes"

get_app_name:
	@#flutter pub global activate rename
	@#export PATH="$PATH":"$HOME/.pub-cache/bin"
	rename getAppName --targets ios,android

fix_build:
	echo "🚀 开始清理 Flutter iOS 构建环境..."
	echo "🧹 清理 Flutter 缓存..."
	flutter clean
	echo "📦 获取 Flutter 依赖..."
	flutter pub get
	echo "🗑️ 删除 iOS Pods 和缓存..."
	cd ios && \
	rm -rf Podfile.lock Pods && \
	rm -rf ~/Library/Developer/Xcode/DerivedData && \
	rm -rf ~/Library/Caches/CocoaPods && \
	rm -rf ~/.cocoapods
	echo "🔄 更新并安装 CocoaPods..."
	cd ios && pod repo update && pod install
	cd ..
	echo "📂 重新生成 Flutter iOS 项目文件..."
	flutter pub get
	echo "✅ 修复流程完成"

# 生成 keystore 文件（storeFile）
genkey:
	@#keytool -genkey -v -keystore ~/ipro4es_app-release-key.jks -keyalg RSA -keysize 2048 -validity 100000 -alias ipro4rs_app-alias
	keytool -genkeypair -v -keystore ~/Dropbox/keystore/ipro4es_app-release-key.jks -keyalg RSA -keysize 2048 -validity 100000 -sigalg SHA256withRSA -alias ipro4rs_app-alias

# 可以验证一下：
keylist:
	keytool -list -v -keystore ~/Dropbox/keystore/ipro4es_app-release-key.jks

# 得到一个可直接安装的 APK 文件：
# 输出位置：build/app/outputs/flutter-apk/app-release.apk
release_apk:
	flutter clean
	flutter build apk --release --no-tree-shake-icons
	shasum -a 256 build/app/outputs/flutter-apk/app-release.apk

# 要上传到 Google Play，官方推荐使用 App Bundle 格式：
# 输出位置：build/app/outputs/bundle/release/app-release.aab
release_aab:
	flutter build appbundle --release
	shasum -a 256 build/app/outputs/bundle/release/app-release.aab

# v4 签名方案的工作方式与其他方案不同。v1、v2 和 v3 签名是嵌入到 APK 文件内部的。而 v4 签名是外部的。
# v4 签名不会修改 APK 文件本身。它会创建一个伴随文件（sibling file），扩展名为 .idsig。
# 您需要检查签名命令输出的目标目录（build/app/outputs/flutter-apk/）。
# 您应该会在生成签名的 APK 旁边看到一个额外的文件：
sign_apk:
	apksigner sign \
	--v1-signing-enabled true \
	--v2-signing-enabled true \
	--v3-signing-enabled true \
	--v4-signing-enabled true \
	--ks ~/Dropbox/keystore/ipro4es_app-release-key.jks \
	--ks-key-alias ipro4rs_app-alias \
	--out build/app/outputs/flutter-apk/app-release-signed.apk \
	build/app/outputs/flutter-apk/app-release.apk

verify_apk:
	@#jarsigner -verify -verbose -certs build/app/outputs/flutter-apk/app-release.apk
	@#jarsigner -verify -verbose -certs build/app/outputs/flutter-apk/app-release-signed.apk
	@#apksigner verify --verbose --print-certs build/app/outputs/flutter-apk/app-release.apk
	apksigner verify --verbose --print-certs build/app/outputs/flutter-apk/app-release-signed.apk
	shasum -a 256 build/app/outputs/flutter-apk/app-release-signed.apk

# 查看 apk 信息,
# 例如: 验证APK的minSDKVersion
aapt_dump:
	aapt dump badging build/app/outputs/flutter-apk/app-release.apk

diff1:
	git diff | diff2html -i stdin -s side -F diff.html

# 👉 ^ 表示它的上一个父提交, 这相当于“查看某个提交到底改了什么”。
diff2:
	git diff $(c1)^ $(c1) -U999999 origin/master | diff2html -i stdin -s side -F diff.html



