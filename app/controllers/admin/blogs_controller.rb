class Admin::BlogsController < Admin::ApplicationController
  skip_before_action :require_authentication, only: [ :new, :create ]

  def new
    if Blog.exists?
      redirect_to edit_admin_blog_path
    else
      @blog = Blog.new
    end
  end

  def create
    if Blog.exists?
      redirect_to edit_admin_blog_path
    else
      @blog = Blog.new(blog_params)

      if @blog.save
        redirect_to edit_admin_blog_path, notice: "Blog was successfully created."
      else
        render :new, status: :unprocessable_entity
      end
    end
  end

  def edit
    @blog = Blog.first
  end

  def update
    @blog = Blog.first

    if @blog.update(blog_params)
      redirect_to edit_admin_blog_path, notice: "Blog was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def blog_params
    params.require(:blog).permit(:title, :subtitle, :author_name, :author_bio, :theme_name, :password, :password_confirmation)
  end
end
