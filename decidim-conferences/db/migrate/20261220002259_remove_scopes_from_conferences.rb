# frozen_string_literal: true

class RemoveScopesFromConferences < ActiveRecord::Migration[8.1]
  def up
    remove_column :decidim_conferences, :decidim_scope_id
    remove_column :decidim_conferences, :scopes_enabled
  end

  def down
    raise ActiveRecord::IrreversibleMigration
  end
end
