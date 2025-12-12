# frozen_string_literal: true

# lib/generators/flash_component_generator.rb
class FlashComponentGenerator < Rails::Generators::Base
  desc "Installs a Tailwind+Stimulus Flash Notification system with Turbo support"

  def create_stimulus_controller
    create_file "app/javascript/controllers/notification_controller.js", <<~JS
      import { Controller } from "@hotwired/stimulus"

      export default class extends Controller {
        static values = {
          delay: { type: Number, default: 5000 },
          animationDuration: { type: Number, default: 400 }
        }

        connect() {
          requestAnimationFrame(() => this.show())
          
          if (this.delayValue > 0) {
            this.timeout = setTimeout(() => this.close(), this.delayValue)
          }
        }

        show() {
          this.element.classList.remove('opacity-0', '-translate-y-4', 'scale-95')
          this.element.classList.add('opacity-100', 'translate-y-0', 'scale-100')
        }

        close(event) {
          if (event) event.preventDefault()
          
          this.element.classList.remove('opacity-100', 'translate-y-0', 'scale-100')
          this.element.classList.add('opacity-0', '-translate-y-4', 'scale-95')

          setTimeout(() => {
            this.element.remove()
          }, this.animationDurationValue)
        }

        disconnect() {
          if (this.timeout) clearTimeout(this.timeout)
        }
      }
    JS
  end

  def create_flash_helper
    create_file "app/helpers/flash_helper.rb", <<~RUBY
      module FlashHelper
        def flash_classes(type)
          base = "pointer-events-auto w-full max-w-sm overflow-hidden rounded-lg shadow-lg ring-1 ring-black ring-opacity-5 transition-all duration-300 ease-out transform opacity-0 -translate-y-4 scale-95 mb-2"
          case type.to_sym
          when :notice, :success
            "\#{base} bg-white border-l-4 border-green-500"
          when :alert, :error
            "\#{base} bg-white border-l-4 border-red-500"
          else
            "\#{base} bg-white border-l-4 border-blue-500"
          end
        end

        def flash_icon(type)
          case type.to_sym
          when :notice, :success
            raw '<svg class="h-6 w-6 text-green-500" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" d="M9 12.75L11.25 15 15 9.75M21 12a9 9 0 11-18 0 9 9 0 0118 0z" /></svg>'
          when :alert, :error
            raw '<svg class="h-6 w-6 text-red-500" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" d="M12 9v3.75m-9.303 3.376c-.866 1.5.217 3.374 1.948 3.374h14.71c1.73 0 2.813-1.874 1.948-3.374L13.949 3.378c-.866-1.5-3.032-1.5-3.898 0L2.697 16.126zM12 15.75h.007v.008H12v-.008z" /></svg>'
          else
            raw '<svg class="h-6 w-6 text-blue-500" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" d="M11.25 11.25l.041-.02a.75.75 0 011.063.852l-.708 2.836a.75.75 0 001.063.853l.041-.021M21 12a9 9 0 11-18 0 9 9 0 0118 0zM12 8.25a.75.75 0 100-1.5.75.75 0 000 1.5z" /></svg>'
          end
        end
      end
    RUBY
  end

  def create_views
    # The Container
    create_file "app/views/shared/_flash_container.html.erb", <<~ERB
      <div id="flash-notifications" 
           class="fixed top-5 left-1/2 transform -translate-x-1/2 z-[100] flex flex-col items-center w-full max-w-md px-4 sm:px-0 pointer-events-none">
        <% flash.each do |type, message| %>
          <%= render "shared/notification", type: type, message: message %>
        <% end %>
      </div>
    ERB

    # The Notification Card
    create_file "app/views/shared/_notification.html.erb", <<~ERB
      <div data-controller="notification"
           data-notification-delay-value="<%= Rails.env.test? ? 2000 : 5000 %>"
           class="<%= flash_classes(type) %> flex items-start p-4 w-full">
        <div class="flex-shrink-0">
          <%= flash_icon(type) %>
        </div>
        <div class="ml-3 w-0 flex-1 pt-0.5">
          <p class="text-sm font-medium text-gray-900"><%= message %></p>
        </div>
        <div class="ml-4 flex flex-shrink-0">
          <button type="button" data-action="notification#close" class="inline-flex rounded-md bg-white text-gray-400 hover:text-gray-500 focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:ring-offset-2">
            <span class="sr-only">Close</span>
            <svg class="h-5 w-5" viewBox="0 0 20 20" fill="currentColor"><path d="M6.28 5.22a.75.75 0 00-1.06 1.06L8.94 10l-3.72 3.72a.75.75 0 101.06 1.06L10 11.06l3.72 3.72a.75.75 0 101.06-1.06L11.06 10l3.72-3.72a.75.75 0 00-1.06-1.06L10 8.94 6.28 5.22z" /></svg>
          </button>
        </div>
      </div>
    ERB
  end

  def update_layout
    if File.exist?("app/views/layouts/application.html.erb")
      inject_into_file "app/views/layouts/application.html.erb", after: "<body>\n" do
        "    <%= render \"shared/flash_container\" %>\n"
      end
    else
      say "Could not find application.html.erb. Please manually add <%= render 'shared/flash_container' %> to your layout.", :red
    end
  end

  def add_turbo_helper
    inject_into_file "app/helpers/application_helper.rb", after: "module ApplicationHelper\n" do
      <<-RUBY
  def render_turbo_flash_messages
    turbo_stream.prepend "flash-notifications" do
      render_to_string(partial: "shared/notification", locals: { type: flash.keys.first, message: flash.values.first })
    end
  end
      RUBY
    end
  end

  def create_specs
    create_file "spec/support/flash_matcher.rb", <<~RUBY
      module FlashMatchers
        def have_flash_message(text, type: :notice)
          color_class = type == :alert ? "border-red-500" : "border-green-500"
          have_css("#flash-notifications .\#{color_class}", text: text)
        end
      end

      RSpec.configure do |config|
        config.include FlashMatchers, type: :system
      end
    RUBY

    create_file "spec/system/flash_notifications_spec.rb", <<~RUBY
      require 'rails_helper'

      RSpec.describe "Flash Notifications", type: :system, js: true do
        it "displays a standard flash message" do
          # You might need to adjust this path to a route that exists in your app
          visit root_path 
          page.execute_script("document.cookie = 'flash_test=true'") # Mock trigger if needed
          # For now, just ensuring the container exists
          expect(page).to have_css("#flash-notifications")
        end
      end
    RUBY
  end
end
