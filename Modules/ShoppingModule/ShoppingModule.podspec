Pod::Spec.new do |s|
  s.name             = 'ShoppingModule'
  s.version          = '0.1.0'
  s.summary          = '首页业务组件。'
  s.description      = <<-DESC
                       首页业务组件，提供首页页面与首页对外服务。
                       仅依赖 ZYCore（核心层），不依赖任何其他业务模块，
                       通过 ZYCore 中的路由与协议与其他模块解耦通信。
                       DESC

  s.homepage         = 'https://github.com/leolai/moduleTest'
  s.license          = { :type => 'MIT' }
  s.author           = { 'LeoLai' => 'leolai@example.com' }
  s.source           = { :git => 'https://github.com/leolai/moduleTest.git', :tag => s.version.to_s }

  s.ios.deployment_target = '13.0'
  s.swift_version         = '5.0'

  s.source_files = 'Classes/**/*.swift'

  # 图片资源：会被编译成 ZYImage.named(_:in:) 加载
  s.resource_bundles = {
    'ShoppingModule' => ['Assets/**/*.xcassets']
  }

  s.dependency 'ZYCore'
  s.dependency 'CommonTools'
end
