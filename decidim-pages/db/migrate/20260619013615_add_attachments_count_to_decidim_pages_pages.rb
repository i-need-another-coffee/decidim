# frozen_string_literal: true

class AddAttachmentsCountToDecidimPagesPages < ActiveRecord::Migration[8.1]
  def change
    add_column :decidim_pages_pages, :attachments_count, :integer, default: 0, null: false
  end
end
