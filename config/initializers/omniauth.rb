require Rails.root.join("lib/omniauth/strategies/naver")

Rails.application.config.middleware.use OmniAuth::Builder do
  # provider :google_oauth2, ENV["GOOGLE_CLIENT_ID"], ENV["GOOGLE_CLIENT_SECRET"], { scope: "email,profile", prompt: "select_account" }
  provider :naver, ENV["NAVER_CLIENT_ID"], ENV["NAVER_CLIENT_SECRET"], scope: "name,email"
end
