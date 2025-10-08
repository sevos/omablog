class Admin::ApplicationController < ApplicationController
  layout "admin"
  skip_before_action :load_blog
  before_action :require_authentication

  private

  def require_authentication
    unless session[:admin_authenticated]
      redirect_to new_admin_sessions_path, alert: "Please log in to access the admin area."
    end
  end
end
