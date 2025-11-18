# Shared examples for models that use the Discard gem for soft deletes.
RSpec.shared_examples "soft deletable" do
  let(:record) { create(described_class.model_name.singular.to_sym) }

  describe "#discard" do
    it "sets discarded_at" do
      expect { record.discard }.to change { record.discarded_at }.from(nil)
    end

    it "excludes the record from .kept scope" do
      record.discard
      expect(described_class.kept).not_to include(record)
    end
  end

  describe "#undiscard" do
    before { record.discard }

    it "clears discarded_at" do
      expect { record.undiscard }.to change { record.discarded_at }.to(nil)
    end
  end
end
