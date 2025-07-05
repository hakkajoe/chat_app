# frozen_string_literal: true

Tailwindcss.configure do |config|
  config.input = "app/assets/stylesheets/application.tailwind.css"
  config.output = "app/assets/builds/application.css"
end
