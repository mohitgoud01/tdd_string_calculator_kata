module StringCalculator
  def self.add(string)
    return 0 unless string.is_a? String
    return 0 if string.empty?
    string.split(/,|\n/).map do |num|
      Integer(num)
    rescue ArgumentError
      0
    end.sum
  end
end