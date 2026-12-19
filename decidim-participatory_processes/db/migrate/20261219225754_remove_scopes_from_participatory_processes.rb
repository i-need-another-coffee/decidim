# frozen_string_literal: true

class RemoveScopesFromParticipatoryProcesses < ActiveRecord::Migration[8.1]
  def up
    remove_column :decidim_participatory_processes, :decidim_scope_id
    remove_column :decidim_participatory_processes, :scopes_enabled
  end

  def down
    raise ActiveRecord::IrreversibleMigration
  end
end
