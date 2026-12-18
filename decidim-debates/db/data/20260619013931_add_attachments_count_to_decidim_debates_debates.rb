# frozen_string_literal: true

class AddAttachmentsCountToDecidimDebatesDebates < ActiveRecord::Migration[8.1]
  class Attachment < ApplicationRecord
    self.table_name = :decidim_attachments
  end

  class Debate < ApplicationRecord
    self.table_name = :decidim_debates_debates
  end

  def up
    counts = Attachment.where(attached_to_type: "Decidim::Debates::Debate").group(:attached_to_id).count

    counts.each { |id, count| Debate.where(id:).update_all(attachments_count: count) } # rubocop:disable Rails/SkipsModelValidations
  end

  def down
    raise ActiveRecord::IrreversibleMigration
  end
end
