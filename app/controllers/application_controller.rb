class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  def append_turbo_modal(frame, url)
    turbo_stream.append("body",
      partial: "providers/show",
      locals: {
        frame: frame,
        url: url
      })
  end
end
