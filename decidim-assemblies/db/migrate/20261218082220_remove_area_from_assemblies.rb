# frozen_string_literal: true

class RemoveAreaFromAssemblies < ActiveRecord::Migration[8.1]
  def up
    remove_column :decidim_assemblies, :decidim_area_id
  end

  def down
    raise ActiveRecord::IrreversibleMigration
  end
end
