class Man
  attr_accessor :name, :fav_things

  def initialize
    @name = 'matt'
    @fav_things = ['bikes', 'computers', 'music']
  end

  def show_things
    fav_things.each { |thing| puts thing }
  end
end

matt = Man.new
katie = Man.new
stew = Man.new
jerry = Man.new

arr = [matt, katie, stew, jerry]

arr.each {|person| "#{person.name}'s favorite things are #{person.show_things}"}

puts
puts
puts
puts arr[2].name
