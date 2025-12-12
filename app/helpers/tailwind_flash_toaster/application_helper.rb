module TailwindFlashToaster
  module ApplicationHelper
    # Generates the Turbo Stream actions to append new flash messages
    def render_turbo_flash_messages
      turbo_stream.prepend "flash-notifications" do
        render_to_string(partial: "shared/notification", locals: { type: :notice, message: flash[:notice] }) if flash[:notice]
        render_to_string(partial: "shared/notification", locals: { type: :alert, message: flash[:alert] }) if flash[:alert]
        # Add other types if necessary
      end
    end
  end
end
