class SessionsController < ApplicationController
  def create
    auth = request.env["omniauth.auth"]

    user = User.from_omniauth(auth)

    session[:user_id] = user.id
    redirect_to root_path, notice: "로그인 성공!"
  rescue => e
    Rails.logger.error(e)
    redirect_to root_path, alert: "로그인 실패"
  end

  def destroy
    reset_session
    redirect_to root_path, notice: "로그아웃 완료!"
  end
end
