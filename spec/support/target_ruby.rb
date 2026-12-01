# frozen_string_literal: true

require 'json'

# The RubyInstaller this tree targets, read from config/target-ruby.json.
# RuntimeContract and the installer version proposal compare their inputs
# with that file, so a synthetic inventory or provenance that should match
# the target takes its version from here, so moving the target needs no
# version-literal edits. A target whose gems differ from the floor baseline
# in new ways still fails the explicit expectations in
# ruby_floor_baseline_spec.rb, which then need review. `require`d explicitly
# by the specs that use it.
module TargetRuby
  # @return [String] e.g. +"4.0.10-1"+
  INSTALLER = JSON.parse(File.read(File.expand_path('../../config/target-ruby.json', __dir__))).fetch('ruby_installer_version').freeze
  # @return [String] e.g. +"4.0.10"+
  VERSION = INSTALLER.split('-').first.freeze
end
