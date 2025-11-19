RSpec.shared_examples "a paginated response" do
  it "returns pagination metadata" do
    expect(response.parsed_body).to include("meta" => hash_including("total", "page", "per_page"))
  end
end
