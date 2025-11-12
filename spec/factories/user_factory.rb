FactoryBot.define do
  factory :user do
    email { Faker::Internet.unique.email }
    name { Faker::Name.full_name }
    password { "SecurePassword123!" }
    role { "member" }

    trait :admin do
      role { "admin" }
    end

    trait :with_workspace do
      after(:create) { |user| create(:workspace_user, user: user, workspace: create(:workspace)) }
    end
  end
end
