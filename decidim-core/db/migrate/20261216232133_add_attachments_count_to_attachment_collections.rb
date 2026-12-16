# frozen_string_literal: true

class AddAttachmentsCountToAttachmentCollections < ActiveRecord::Migration[8.1]
  def change
    add_column :decidim_attachment_collections, :attachments_count, :integer, default: 0, null: false
  end
end
