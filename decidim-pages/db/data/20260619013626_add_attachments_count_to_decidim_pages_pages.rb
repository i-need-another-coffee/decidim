# frozen_string_literal: true

class AddAttachmentsCountToDecidimPagesPages < ActiveRecord::Migration[8.1]
  class Attachment < ApplicationRecord
    self.table_name = :decidim_attachments
  end

  class Page < ApplicationRecord
    self.table_name = :decidim_pages_pages
  end

  def up
    counts = Attachment.where(attached_to_type: "Decidim::Pages::Page").group(:attached_to_id).count

    counts.each { |id, count| Page.where(id:).update_all(attachments_count: count) } # rubocop:disable Rails/SkipsModelValidations
  end

  def down
    raise ActiveRecord::IrreversibleMigration
  end
end
