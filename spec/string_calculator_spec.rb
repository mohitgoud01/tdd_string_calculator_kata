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

  it "returns the number when a single number is passed in as a string" do
    expect(StringCalculator.add("4")).to eq(4)
  end

  it "returns the sum of two numbers when two numbers are passed in as a string" do
    expect(StringCalculator.add("1,2")).to eq(3)
    expect(StringCalculator.add("10,20")).to eq(30)
  end

  it "returns the sum of multiple numbers when multiple numbers are passed in as a string" do
    expect(StringCalculator.add("1,2,3,4,5")).to eq(15)
  end

  it "ignores non-numeric values and treats them as 0" do
    expect(StringCalculator.add("1,abc,3")).to eq(4)
    expect(StringCalculator.add("xyz,5,6")).to eq(11)
  end

  it "raises an exception when negative numbers are passed in" do
    expect { StringCalculator.add("1,-2,3") }.to raise_error("negative numbers not allowed -2")
    expect { StringCalculator.add("-1,-5,6") }.to raise_error("negative numbers not allowed -1,-5")
  end

  it "handles new lines between numbers" do
    expect(StringCalculator.add("1\n2,3")).to eq(6)
    expect(StringCalculator.add("10\n20\n30")).to eq(60)
  end

  it "handles combination of new lines and commas" do
    expect(StringCalculator.add("1\n2,3\n4,5")).to eq(15)
  end

  it "supports custom delimiters" do
    expect(StringCalculator.add("//;\n1;2;3")).to eq(6)
    expect(StringCalculator.add("//|\n4|5|6")).to eq(15)
  end

  it "supports custom delimiters with non-numeric values" do
    expect(StringCalculator.add("//;\n1;abc;3")).to eq(4)
    expect(StringCalculator.add("//|\nxyz|5|6")).to eq(11)
  end

  it "raises an exception for negative numbers with custom delimiters" do
    expect { StringCalculator.add("//;\n1;-2;3") }.to raise_error("negative numbers not allowed -2")
    expect { StringCalculator.add("//|\n-1|-5|6") }.to raise_error("negative numbers not allowed -1,-5")
  end

  it "handles custom delimiters along with new lines" do
    expect(StringCalculator.add("//;\n1;2\n3;4")).to eq(10)
    expect(StringCalculator.add("//|\n4|5\n6|7")).to eq(22)
  end
end