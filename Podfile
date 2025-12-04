platform :ios, '13.0'

target 'AlibyMobile' do
  use_frameworks!

  # Pods for AlibyMobile
  pod 'IQKeyboardManagerSwift'
  pod 'PhoneNumberKit', '~> 3.7'
  pod 'iProgressHUD', '~> 1.1.1'
  pod 'iLoader'
  pod 'KeychainSwift'
  pod 'TOCropViewController'
  pod 'BigInt'
  pod 'GzipSwift'
  # pod 'mobile-ffmpeg-full-gpl'
  pod 'ffmpeg-kit-full-gpl', '~> 6.0'
  pod 'Pulsator'
  pod 'DropDown'
  pod 'web3swift', '~> 2.2'

  target 'AlibyMobileTests' do
    inherit! :search_paths
    # Pods for testing
  end

  target 'AlibyMobileUITests' do
    # Pods for testing
  end
end

post_install do |installer|
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '13.0'
    end
  end
end
