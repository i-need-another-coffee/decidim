# frozen_string_literal: true

class AddAttachmentsCountToProposals < ActiveRecord::Migration[8.1]
  class Attachment < ApplicationRecord
    self.table_name = :decidim_attachments
  end

  class Proposal < ApplicationRecord
    self.table_name = :decidim_proposals_proposals
  end

  def up
    counts = Attachment.where(attached_to_type: "Decidim::Proposals::Proposal").group(:attached_to_id).count

    counts.each { |id, count| Proposal.where(id:).update_all(attachments_count: count) } # rubocop:disable Rails/SkipsModelValidations
  end

  def down
    raise ActiveRecord::IrreversibleMigration
  end
end
