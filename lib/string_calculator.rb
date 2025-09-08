module StringCalculator
  def self.add(string)
    return 0 unless string.is_a? String
    return 0 if string.empty?
    if string.start_with?("//")
      delimiter, numbers = string.match(%r{//(.+)\n(.*)})[1,2]
      numbers.split(/#{Regexp.escape(delimiter)}/).map do |num|
        Integer(num)
      rescue ArgumentError
        0
      end.sum
    else
      string.split(/,|\n/).map do |num|
        Integer(num)
      rescue ArgumentError
        0
      end.sum
    end
  end
end