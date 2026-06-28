Pod::Spec.new do |s|
  s.name             = 'TabBarModule'
  s.version          = '0.1.0'
  s.summary          = 'TabBar 业务组件（底部导航容器）。'
  s.description      = <<-DESC
                       TabBar 业务组件，提供主底部导航容器。
                       仅依赖 ZYCore（核心层），不依赖任何业务模块。
                       它通过 ZYCore 的路由 URL 取得首页/我的等子页面，
                       因此与各业务模块彻底解耦——新增/移除 Tab 时，
                       只需调整本模块内部的路由地址常量即可。
                       DESC

  s.homepage         = 'https://github.com/leolai/moduleTest'
  s.license          = { :type => 'MIT' }
  s.author           = { 'LeoLai' => 'leolai@example.com' }
  s.source           = { :git => 'https://github.com/leolai/moduleTest.git', :tag => s.version.to_s }

  s.ios.deployment_target = '13.0'
  s.swift_version         = '5.0'

  s.source_files = 'Classes/**/*.swift'

  s.resource_bundles = {
    'TabBarModule' => ['Assets/**/*.xcassets']
  }

  s.dependency 'ZYCore'
end
