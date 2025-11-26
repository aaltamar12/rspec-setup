# Custom matchers for Money objects (monetize gem).
#
# Usage:
#   expect(result.amount).to eq_money("10.50", "USD")
#   expect(fee).to be_positive_money
#   expect(result.total).to be_within_cents(1).of(Money.new(1000, "USD"))
RSpec::Matchers.define :eq_money do |amount, currency = "USD"|
  match do |actual|
    expected = Money.from_amount(BigDecimal(amount.to_s), currency)
    actual == expected
  end

  failure_message do |actual|
    "expected #{actual.inspect} to equal #{amount} #{currency}"
  end
end

RSpec::Matchers.define :be_positive_money do
  match { |actual| actual.is_a?(Money) && actual.positive? }
  failure_message { |actual| "expected #{actual.inspect} to be a positive Money amount" }
end

RSpec::Matchers.define :be_within_cents do |delta|
  chain(:of) { |expected| @expected = expected }

  match do |actual|
    (@expected.fractional - actual.fractional).abs <= delta
  end

  failure_message do |actual|
    "expected #{actual.inspect} to be within #{delta} cents of #{@expected.inspect}"
  end
end
