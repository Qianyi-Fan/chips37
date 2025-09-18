class WordGuesserGame
  # add the necessary class methods, attributes, etc. here
  # to make the tests in spec/wordguesser_game_spec.rb pass.

  # Get a word from remote "random word" service

  attr_reader :word, :guesses, :wrong_guesses

  def initialize(word)
    @word = word
    @guesses = ''
    @wrong_guesses = ''
  end

  def guess(letter)

    if letter.nil? || letter.empty? || letter !~ /^[a-zA-Z]$/
      raise ArgumentError
    end

    return false unless letter =~ /^[a-z]$/
    letter = letter.downcase
    
    return false if @guesses.include?(letter) || @wrong_guesses.include?(letter)

    if @word.include?(letter)
      @guesses += letter
      return true
    else
      @wrong_guesses += letter
      return true

    end
  end

  def word_with_guesses
    printed_word = ''
    word.each_char do |letter|
      if @guesses.include?(letter)
        printed_word += letter
      else
        printed_word += '-'
      end
    end
    printed_word
  end

  def check_win_or_lose
    if word.chars.all? { |letter| @guesses.include?(letter) }
      return :win
    elsif wrong_guesses.length >= 7
      return :lose
    else
      return :play
    end
  end

  # You can test it by installing irb via $ gem install irb
  # and then running $ irb -I. -r app.rb
  # And then in the irb: irb(main):001:0> WordGuesserGame.get_random_word
  #  => "cooking"   <-- some random word
  def self.get_random_word
    require 'uri'
    require 'net/http'
    uri = URI('http://randomword.saasbook.info/RandomWord')
    Net::HTTP.new('randomword.saasbook.info').start do |http|
      return http.post(uri, "").body
    end
  end
end
