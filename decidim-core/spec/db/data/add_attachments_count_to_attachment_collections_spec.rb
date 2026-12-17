# frozen_string_literal: true

require "spec_helper"

require "./db/data/20261216232327_add_attachments_count_to_attachment_collections"

describe AddAttachmentsCountToAttachmentCollections do
  let(:migrator) do
    described_class.new.tap do |migration|
      migration.verbose = false
    end
  end

  describe "#up" do
    it "resets attachments_count to the number of attachments in the collection" do
      first = create(:attachment_collection)
      second = create(:attachment_collection)
      create_list(:attachment, 3, attachment_collection: first)
      create_list(:attachment, 2, attachment_collection: second)

      # The counter cache can be out of sync with the actual rows.
      [first, second].each do |record|
        # rubocop:disable-next Rails/SkipsModelValidations
        record.update_column(:attachments_count, 0)
      end

      migrator.migrate(:up)

      expect(first.reload.attachments_count).to eq(3)
      expect(second.reload.attachments_count).to eq(2)
    end

    it "counts in a single grouped query instead of one count per record" do
      create_list(:attachment, 3, attachment_collection: create(:attachment_collection))
      create_list(:attachment, 2, attachment_collection: create(:attachment_collection))

      queries = capture_queries { migrator.migrate(:up) }
      count_queries = queries.select { |sql| sql.include?("COUNT(*)") }

      expect(count_queries.length).to eq(1)
      expect(count_queries.first).to include("GROUP BY")
    end
  end

  def capture_queries
    queries = []
    subscriber = ActiveSupport::Notifications.subscribe("sql.active_record") { |_, _, _, _, data| queries << data[:sql] }
    yield
    queries
  ensure
    ActiveSupport::Notifications.unsubscribe(subscriber)
  end
end
