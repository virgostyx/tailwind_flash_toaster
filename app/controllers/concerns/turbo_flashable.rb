# frozen_string_literal: true

module TurboFlashable
  extend ActiveSupport::Concern

  def render_turbo_flash
    turbo_stream.prepend "flash-notifications", partial: "shared/notification", locals: { type: flash.keys.first, message: flash.values.first }
  end
end
