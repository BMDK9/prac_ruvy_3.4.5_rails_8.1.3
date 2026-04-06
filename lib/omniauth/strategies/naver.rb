require "omniauth-oauth2"

module OmniAuth
  module Strategies
    class Naver < OmniAuth::Strategies::OAuth2
      option :name, "naver"

      option :client_options, {
        site: "https://nid.naver.com",
        authorize_url: "/oauth2.0/authorize",
        token_url: "/oauth2.0/token"
      }

      option :authorize_options, [ :scope, :state ]

      # def authorize_params
      #   super.tap { |params| params[:redirect_uri] = callback_url }
      # end

      uid { raw_info["id"] }

      info do
        {
          name: raw_info["name"],
          email: raw_info["email"]
        }
      end

      def raw_info
        @raw_info ||= access_token.get("https://openapi.naver.com/v1/nid/me").parsed["response"]
      end
    end
  end
end
