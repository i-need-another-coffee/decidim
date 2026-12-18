# frozen_string_literal: true

class RemoveScopesFromAssemblies < ActiveRecord::Migration[8.1]
  def up
    remove_column :decidim_assemblies, :decidim_scope_id
    remove_column :decidim_assemblies, :scopes_enabled
  end

  def down
    raise ActiveRecord::IrreversibleMigration
  end
end
