require "rails_helper"

RSpec.describe Users::Register do
  subject(:service) { described_class.new(params) }

  let(:workspace) { create(:workspace) }
  let(:params) { { email: "new@example.com", name: "Alice", workspace: workspace, password: "Secure123!" } }

  describe "#call" do
    context "with valid params" do
      it "creates a user" do
        expect { service.call }.to change(User, :count).by(1)
      end

      it "returns the created user" do
        result = service.call
        expect(result).to be_a(User)
        expect(result.email).to eq("new@example.com")
      end

      it "sends welcome email" do
        expect { service.call }.to have_enqueued_mail(UserMailer, :welcome)
      end
    end

    context "with duplicate email" do
      before { create(:user, email: "new@example.com", workspace: workspace) }

      it "raises DuplicateEmailError" do
        expect { service.call }.to raise_error(Users::DuplicateEmailError)
      end

      it "does not create a user" do
        expect { service.call }.to raise_error(Users::DuplicateEmailError)
          .and not_change(User, :count)
      end
    end

    context "with Timecop" do
      it "sets created_at correctly" do
        Timecop.freeze(Time.utc(2025, 6, 15, 12, 0, 0)) do
          user = service.call
          expect(user.created_at).to eq(Time.utc(2025, 6, 15, 12, 0, 0))
        end
      end
    end
  end
end
