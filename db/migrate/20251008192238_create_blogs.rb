class CreateBlogs < ActiveRecord::Migration[8.1]
  def change
    create_table :blogs do |t|
      t.string :title, default: "My Omablog"
      t.string :subtitle, default: "Thoughts, ideas, and stories"

      t.timestamps
    end
  end
end
