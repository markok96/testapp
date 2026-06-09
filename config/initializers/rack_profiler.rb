if Rails.env.development?
  require "rack-mini-profiler"
  Rack::MiniProfiler.config.position = "bottom-right"
  Rack::MiniProfiler.config.start_hidden = false
end
