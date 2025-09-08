require 'string_calculator'

RSpec.describe StringCalculator, "#add" do

  it "returns 0 for empty string" do
    expect("").to eq(0)
  end

end