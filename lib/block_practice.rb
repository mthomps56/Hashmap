def block_practice(thing1, thing2, thing3)
  yield thing1, thing2, thing3
  puts "end of method"
end

block_practice('thing1', 'thing2', 'thing3') do |thing, thing2|
  thing2
end



