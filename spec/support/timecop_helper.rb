# Ensures Timecop is always unfrozen after each example.
# Without this, a failed freeze inside a let can leak into subsequent specs,
# causing intermittent date-comparison failures that are hard to reproduce.
RSpec.configure do |config|
  config.after(:each) do
    Timecop.return
  end

  config.around(:each, :frozen_time) do |example|
    Timecop.freeze(Time.zone.parse("2025-01-15 12:00:00")) do
      example.run
    end
  end
end
