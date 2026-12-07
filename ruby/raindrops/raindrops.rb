# frozen_string_literal: true

# Write your code for the 'Raindrops' exercise in this file. Make the tests in
# `raindrops_test.rb` pass.
#
# To get started with TDD, see the `README.md` file in your
# `ruby/raindrops` directory.

class Raindrops
  def self.convert(number)
    result = String.new('')

    result << 'Pling' if (number % 3).zero?
    result << 'Plang' if (number % 5).zero?
    result << 'Plong' if (number % 7).zero?

    result.empty? ? number.to_s : result
  end
end
