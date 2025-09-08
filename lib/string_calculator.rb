module StringCalculator
  def self.add(string)
    return 0 unless string.is_a? String
    return 0 if string.empty?
    if string.start_with?("//")
      delimiter, numbers = string.match(%r{//(.+)\n(.*)})[1,2]
      nums = numbers.split(/#{Regexp.escape(delimiter)}/).map do |num|
        Integer(num)
      rescue ArgumentError
        0
      end
    else
      nums = string.split(/,|\n/).map do |num|
        Integer(num)
      rescue ArgumentError
        0
      end
    end

    negatives = nums.select { |n| n < 0 }
    if negatives.any?
      raise "negative numbers not allowed #{negatives.join(',')}"
    end

    nums.sum
  end
end