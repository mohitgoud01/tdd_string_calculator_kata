require 'string_calculator'

RSpec.describe StringCalculator, "#add" do

  it "returns 0 for empty string" do
    expect(StringCalculator.add("")).to eq(0)
  end

  it "returns 0 for passing value other then string" do
    expect(StringCalculator.add(2)).to eq(0)
    expect(StringCalculator.add(nil)).to eq(0)
    expect(StringCalculator.add([])).to eq(0)
  end
end