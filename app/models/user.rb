class User < ApplicationRecord
  validates :provider, presence: true
  validates :uid, presence: true

  def self.from_omniauth(auth)
    user = find_or_initialize_by(provider: auth.provider, uid: auth.uid)
    user.email = auth.info.email || "temp_#{SecureRandom.hex}@naver.com"
    user.name  = auth.info.name
    user.save!
    user
  end
end
