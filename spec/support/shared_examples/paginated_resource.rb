# Shared examples for any service or controller that returns paginated results.
RSpec.shared_examples "a paginated resource" do |klass, collection_key|
  let(:per_page) { 10 }

  context "when page 1 is requested" do
    it "returns at most per_page records" do
      create_list(collection_key, per_page + 5)
      result = klass.call(page: 1, per_page: per_page)
      expect(result.records.size).to be <= per_page
    end

    it "includes pagination metadata" do
      result = klass.call(page: 1, per_page: per_page)
      expect(result).to respond_to(:total_count)
      expect(result).to respond_to(:total_pages)
    end
  end

  context "when requesting a page beyond total" do
    it "returns an empty collection" do
      result = klass.call(page: 9999, per_page: per_page)
      expect(result.records).to be_empty
    end
  end

  context "with ordering" do
    it "returns records in consistent order across pages" do
      create_list(collection_key, 20)
      page1 = klass.call(page: 1, per_page: 5).records.map(&:id)
      page2 = klass.call(page: 2, per_page: 5).records.map(&:id)
      expect((page1 & page2)).to be_empty
    end
  end
end
