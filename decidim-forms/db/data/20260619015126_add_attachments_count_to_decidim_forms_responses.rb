# frozen_string_literal: true

class AddAttachmentsCountToDecidimFormsResponses < ActiveRecord::Migration[8.1]
  class Attachment < ApplicationRecord
    self.table_name = :decidim_attachments
  end

  class Response < ApplicationRecord
    self.table_name = :decidim_forms_responses
  end

  def up
    counts = Attachment.where(attached_to_type: "Decidim::Forms::Response").group(:attached_to_id).count

    counts.each { |id, count| Response.where(id:).update_all(attachments_count: count) } # rubocop:disable Rails/SkipsModelValidations
  end

  def down
    raise ActiveRecord::IrreversibleMigration
  end
end
