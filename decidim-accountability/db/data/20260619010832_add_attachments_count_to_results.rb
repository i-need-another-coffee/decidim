# frozen_string_literal: true

class AddAttachmentsCountToResults < ActiveRecord::Migration[8.1]
  class Attachment < ApplicationRecord
    self.table_name = :decidim_attachments
  end

  class Result < ApplicationRecord
    self.table_name = :decidim_accountability_results
  end

  def up
    counts = Attachment.where(attached_to_type: "Decidim::Accountability::Result").group(:attached_to_id).count

    counts.each { |id, count| Result.where(id:).update_all(attachments_count: count) } # rubocop:disable Rails/SkipsModelValidations
  end

  def down
    raise ActiveRecord::IrreversibleMigration
  end
end
