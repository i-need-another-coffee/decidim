# frozen_string_literal: true

class AddAttachmentsCountToOrganizations < ActiveRecord::Migration[8.1]
  def up
    ids = Decidim::Organization.unscoped.pluck(:id)
    ids.each { |id| Decidim::Organization.unscoped.reset_counters(id, :attachments_count) }
  end

  def down
    raise ActiveRecord::IrreversibleMigration
  end
end
