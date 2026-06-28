Pod::Spec.new do |s|
  s.name             = 'ZYCore'
  s.version          = '0.1.0'
  s.summary          = '组件化核心层：路由、服务注册器、协议契约、基类。'
  s.description      = <<-DESC
                       ZYCore 是组件化架构的核心层，提供：
                       - Router：基于 URL 的页面路由，实现跳转解耦；
                       - ServiceLocator：协议→实现 的服务注册器，实现通信解耦；
                       - ModuleRoute：模块间共享的路由地址常量（字符串契约）；
                       - Protocols：跨模块通信的服务协议定义。
                       所有业务模块都只依赖 ZYCore，彼此之间不依赖。
                       DESC

  s.homepage         = 'https://github.com/leolai/moduleTest'
  s.license          = { :type => 'MIT' }
  s.author           = { 'LeoLai' => 'leolai@example.com' }
  s.source           = { :git => 'https://github.com/leolai/moduleTest.git', :tag => s.version.to_s }

  s.ios.deployment_target = '13.0'
  s.swift_version         = '5.0'

  s.source_files = 'Classes/**/*.swift'


end
