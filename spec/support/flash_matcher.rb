# frozen_string_literal: true

module FlashMatchers
  def have_flash_message(text, type: :notice)
    color_class = type == :alert ? "border-red-500" : "border-green-500"

    have_css("#flash-notifications .#{color_class}", text: text)
  end
end

RSpec.configure do |config|
  config.include FlashMatchers, type: :system
end