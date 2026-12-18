# frozen_string_literal: true

class AddAttachmentsCountToAttachmentCollections < ActiveRecord::Migration[8.1]
  class Attachment < ApplicationRecord
    self.table_name = :decidim_attachments
  end

  class AttachmentCollection < ApplicationRecord
    self.table_name = :decidim_attachment_collections
  end

  def up
    counts = Attachment.where.not(attachment_collection_id: nil).group(:attachment_collection_id).count

    counts.each { |id, count| AttachmentCollection.where(id:).update_all(attachments_count: count) } # rubocop:disable Rails/SkipsModelValidations
  end

  def down
    raise ActiveRecord::IrreversibleMigration
  end
end
