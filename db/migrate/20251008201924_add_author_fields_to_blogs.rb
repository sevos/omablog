class AddAuthorFieldsToBlogs < ActiveRecord::Migration[8.1]
  def change
    add_column :blogs, :author_name, :string
    add_column :blogs, :author_bio, :text

    # Set default value for existing records
    reversible do |dir|
      dir.up do
        Blog.reset_column_information
        Blog.update_all(author_name: "Anonymous")
      end
    end

    change_column_null :blogs, :author_name, false
  end
end
