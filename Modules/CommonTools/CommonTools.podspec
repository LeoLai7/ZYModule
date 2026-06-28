Pod::Spec.new do |s|
  s.name             = 'CommonTools'
  s.version          = '0.1.0'
  s.summary          = '公共工具组件：UI 扩展、主题、日志、组件 bundle 图片加载等。'

  s.description      = <<-DESC
                       CommonTools 是组件化架构中最底层的公共工具组件，集中存放
                       多个业务模块都会用到的东西，避免重复造轮子：
                       - UIColor / UIFont / UIView / String 等常用扩展；
                       - ZYTheme 统一主题色与字号；
                       - ZYLog 统一日志输出；
                       - ZYScreen 屏幕适配常量；
                       - ZYImage 从「任意组件的 bundle」加载图片的工具。
                       它不依赖任何其他组件（包括 ZYCore），可被任意模块依赖。
                       DESC

  s.homepage         = 'https://github.com/leolai/moduleTest'
  s.license          = { :type => 'MIT' }
  s.author           = { 'LeoLai' => 'leolai@example.com' }
  s.source           = { :git => 'https://github.com/leolai/moduleTest.git', :tag => s.version.to_s }

  s.ios.deployment_target = '13.0'
  s.swift_version         = '5.0'

  s.source_files = 'Classes/**/*.swift'

  # 公共工具自身不依赖任何业务组件 / 核心层，保持最底层、可被任意模块复用。
  s.dependency 'SnapKit', '~> 5.6.0'
end
