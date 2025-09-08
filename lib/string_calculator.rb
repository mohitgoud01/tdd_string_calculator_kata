module StringCalculator
    def self.add(string)
        return 0 unless string.is_a?(String) && !string.empty?

        delimiter = /,|\n/
        numbers = string

        if string.start_with?("//")
            m = string.match(%r{//(.+)\n(.*)})
            delimiter = Regexp.new(Regexp.escape(m[1]))
            numbers = m[2]
        end

        nums = numbers.split(delimiter).map { |n| Integer(n) rescue 0 }
        negatives = nums.select { |n| n < 0 }
        raise "negative numbers not allowed #{negatives.join(',')}" if negatives.any?

        nums.sum
    end
end
