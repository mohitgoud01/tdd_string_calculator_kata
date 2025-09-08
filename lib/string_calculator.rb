module StringCalculator
  def self.add(string)
    return 0 unless string.is_a? String
    return 0 if string.empty?
    string.split(',').map(&:to_i).sum
  end
end