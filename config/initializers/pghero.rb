Rails.application.config.after_initialize do
  PgHero::HomeController.http_basic_authenticate_with(
    name: ENV.fetch("PGHERO_USERNAME", "admin"),
    password: ENV.fetch("PGHERO_PASSWORD", "secret")
  )
end
