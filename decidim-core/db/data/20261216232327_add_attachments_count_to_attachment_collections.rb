# frozen_string_literal: true

class AddAttachmentsCountToAttachmentCollections < ActiveRecord::Migration[8.1]
  def up
    ids = Decidim::AttachmentCollection.unscoped.pluck(:id)
    ids.each { |id| Decidim::AttachmentCollection.unscoped.reset_counters(id, :attachments_count) }
  end

  def down
    raise ActiveRecord::IrreversibleMigration
  end
end
