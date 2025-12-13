require_relative "lib/tailwind_flash_toaster/version"

Gem::Specification.new do |spec|
  spec.name        = "tailwind_flash_toaster"
  spec.version     = TailwindFlashToaster::VERSION
  spec.authors     = [ "virgostyx" ]
  spec.email       = [ "virgostyx@gmail.com" ]
  spec.homepage    = "https://github.com/virgostyx/tailwind_flash_toaster"
  spec.summary     = "Tailwind-styled toast notifications for Rails flash messages."
  spec.description = "TailwindFlashToaster provides a lightweight, plug-and-play UI for rendering Rails flash messages as toast notifications using Tailwind CSS, with sensible defaults and easy customization."
  spec.license     = "MIT"

  # Prevent pushing this gem to RubyGems.org. To allow pushes either set the "allowed_push_host"
  # to allow pushing to a single host or delete this section to allow pushing to any host.
  spec.metadata["allowed_push_host"] = "TODO: Set to 'http://mygemserver.com'"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/virgostyx/tailwind_flash_toaster"
  spec.metadata["changelog_uri"] = "https://github.com/virgostyx/tailwind_flash_toaster/blob/main/CHANGELOG.md"

  spec.files = Dir.chdir(File.expand_path(__dir__)) do
    Dir["{app,config,db,lib}/**/*", "MIT-LICENSE", "Rakefile", "README.md"]
  end

  spec.required_ruby_version = ">= 3.4.0"

  spec.add_dependency "rails", ">= 8.0.0"
end
