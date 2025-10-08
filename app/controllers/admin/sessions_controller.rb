class Admin::SessionsController < Admin::ApplicationController
  skip_before_action :require_authentication, only: [ :new, :create ]

  def new
  end

  def create
    blog = Blog.first

    if blog&.authenticate(params[:password])
      session[:admin_authenticated] = true
      redirect_to edit_admin_blog_path, notice: "Successfully logged in."
    else
      flash.now[:alert] = "Invalid password."
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    session[:admin_authenticated] = nil
    redirect_to root_path, notice: "Successfully logged out."
  end
end
