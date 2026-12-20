# frozen_string_literal: true

class RemoveAreaFromParticipatoryProcesses < ActiveRecord::Migration[8.1]
  def up
    remove_column :decidim_participatory_processes, :decidim_area_id
  end

  def down
    raise ActiveRecord::IrreversibleMigration
  end
end
