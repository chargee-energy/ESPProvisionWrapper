Pod::Spec.new do |s|
    s.name                     = 'ESPProvisionWrapper'
    s.summary                  = 'Objective-C-compatible wrapper around ESPProvision.'
    s.description              = <<-DESC
                                 A thin Swift wrapper around the ESPProvision library that exposes
                                 its provisioning APIs to Objective-C (and, by extension, to
                                 Kotlin/Native consumers via the Chargee SDK).
                                 DESC
    s.version                  = '0.0.2'
    s.homepage                 = 'https://github.com/chargee-energy/ESPProvisionWrapper'
    s.authors                  = { 'Chargee' => 'erwin@chargee.energy' }
    s.license                  = { :type => 'Apache-2.0', :file => 'LICENSE' }
    s.source                   = { :git => 'https://github.com/chargee-energy/ESPProvisionWrapper.git', :tag => s.version.to_s }
    s.source_files             = 'Source/**/*'
    s.swift_version            = '5.0'
    s.ios.deployment_target    = '13.0'
    s.dependency 'ESPProvision'
end