# frozen_string_literal: true

require 'json'

# The RubyInstaller and Ruby-GNOME version this tree targets, read from
# config/target-ruby.json. RuntimeContract and the installer version proposal
# compare their inputs with that file (a contract is promotable only at the
# target GTK version), so a synthetic inventory, provenance or GTK root that
# should match the target takes its version from here, so moving the target
# needs no version-literal edits. A target whose gems differ from the floor baseline
# in new ways still fails the explicit expectations in
# ruby_floor_baseline_spec.rb, which then need review. `require`d explicitly
# by the specs that use it.
module TargetRuby
  TARGET = JSON.parse(File.read(File.expand_path('../../config/target-ruby.json', __dir__))).freeze
  private_constant :TARGET
  # @return [String] e.g. +"4.0.10-1"+
  INSTALLER = TARGET.fetch('ruby_installer_version').freeze
  # @return [String] e.g. +"4.0.10"+
  VERSION = INSTALLER.split('-').first.freeze
  # @return [String] the target Ruby-GNOME (gtk3) version, e.g. +"4.4.0"+
  GTK = TARGET.fetch('gtk_version').freeze
end
