module JsonHelper
  def json_body = JSON.parse(response.body)
  def json_errors = json_body.dig("errors") || []
end
RSpec.configure { |c| c.include JsonHelper, type: :request }
