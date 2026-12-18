# frozen_string_literal: true

class AddAttachmentsCountToDecidimInitiatives < ActiveRecord::Migration[8.1]
  class Attachment < ApplicationRecord
    self.table_name = :decidim_attachments
  end

  class Initiative < ApplicationRecord
    self.table_name = :decidim_initiatives
  end

  def up
    counts = Attachment.where(attached_to_type: "Decidim::Initiative").group(:attached_to_id).count

    counts.each { |id, count| Initiative.where(id:).update_all(attachments_count: count) } # rubocop:disable Rails/SkipsModelValidations
  end

  def down
    raise ActiveRecord::IrreversibleMigration
  end
end
