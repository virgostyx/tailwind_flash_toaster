# frozen_string_literal: true

module FlashHelper
  def flash_classes(type)
    base = "pointer-events-auto w-full max-w-sm overflow-hidden rounded-lg shadow-lg ring-1 ring-black ring-opacity-5 transition-all duration-300 ease-out transform opacity-0 -translate-y-4 scale-95 mb-2"

    case type.to_sym
    when :notice, :success
      "#{base} bg-white border-l-4 border-green-500"
    when :alert, :error
      "#{base} bg-white border-l-4 border-red-500"
    else # info
      "#{base} bg-white border-l-4 border-blue-500"
    end
  end

  def flash_icon(type)
    case type.to_sym
    when :notice, :success
      # Check Circle Icon
      raw '<svg class="h-6 w-6 text-green-500" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" d="M9 12.75L11.25 15 15 9.75M21 12a9 9 0 11-18 0 9 9 0 0118 0z" /></svg>'
    when :alert, :error
      # Exclamation Triangle Icon
      raw '<svg class="h-6 w-6 text-red-500" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" d="M12 9v3.75m-9.303 3.376c-.866 1.5.217 3.374 1.948 3.374h14.71c1.73 0 2.813-1.874 1.948-3.374L13.949 3.378c-.866-1.5-3.032-1.5-3.898 0L2.697 16.126zM12 15.75h.007v.008H12v-.008z" /></svg>'
    else
      # Info Icon
      raw '<svg class="h-6 w-6 text-blue-500" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" d="M11.25 11.25l.041-.02a.75.75 0 011.063.852l-.708 2.836a.75.75 0 001.063.853l.041-.021M21 12a9 9 0 11-18 0 9 9 0 0118 0zM12 8.25a.75.75 0 100-1.5.75.75 0 000 1.5z" /></svg>'
    end
  end
end