class AddThemeFieldsToBlog < ActiveRecord::Migration[8.1]
  def change
    add_column :blogs, :theme_name, :string
    add_column :blogs, :theme_colors, :json
  end
end
