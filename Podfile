# 使用 master repo
source 'https://github.com/CocoaPods/Specs.git'

platform :ios, '13.0'

# 安装配置
install! 'cocoapods',
  :deterministic_uuids => false

target 'ZYModule' do
  use_frameworks!

  # ===== 组件化：本地业务组件 =====
  # 业务模块只依赖 ZYCore，彼此之间不依赖（见各自 podspec），
  # 这里只需让宿主引入它们，对 ZYCore 的依赖会自动传递。
  pod 'CommonTools',  :path => 'Modules/CommonTools'
  pod 'ZYCore',       :path => 'Modules/ZYCore'
  pod 'HomeModule',   :path => 'Modules/HomeModule'
  pod 'MineModule',   :path => 'Modules/MineModule'
  pod 'DetailModule', :path => 'Modules/DetailModule'
  pod 'TabBarModule', :path => 'Modules/TabBarModule'
  pod 'ShoppingModule', :path => 'Modules/ShoppingModule'

  # 其他三方依赖
  # pod 'Alamofire', '5.8.1'
  pod 'SnapKit', '~> 5.6.0'
end

post_install do |installer|
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '13.0'
      config.build_settings['SWIFT_VERSION'] = '5.0'
    end
  end
end
