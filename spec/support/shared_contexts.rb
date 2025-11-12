RSpec.shared_context "with authenticated user" do
  let(:workspace) { create(:workspace) }
  let(:user) { create(:user, workspace: workspace) }
  let(:auth_headers) { { "Authorization" => "Bearer #{user.generate_token}" } }
end

RSpec.shared_examples "a paginated endpoint" do |resource_name|
  it "returns paginated results with metadata" do
    expect(response).to have_http_status(:ok)
    body = JSON.parse(response.body, symbolize_names: true)
    expect(body).to have_key(:data)
    expect(body).to have_key(:meta)
    expect(body[:meta]).to include(:total, :page, :per_page)
  end
end
