require 'pry-byebug'

class Node
  attr_accessor :key, :value, :next_node, :data
 
  def initialize(key = nil, value = nil, next_node = nil)
    @data = {}
    @key = key
    @value = value
    @next_node = next_node
    @data[@key] = @value
  end
end

class LinkedList
  attr_accessor :head, :tail, :length

  def initialize(head = nil, tail = nil)
    self.head = head
    self.tail = tail
    self.length = 0
  end

  def append(node)
    self.head = node if self.head.nil?
    self.tail.next_node = node unless self.tail.nil?
    self.tail = node
  end

  def prepend(node)
    place_holder = self.head
    self.head = node
    head.next_node = place_holder
  end

  def traverse_list(index = nil, counter = 0, start_with_head = true)
    current_node = head
    while current_node = current_node.next_node
      yield current_node, index, counter, start_with_head if block_given?
      counter += 1
      start_with_head = false
    end
  end
end

class HashMap
  attr_accessor :load_factor, :capacity, :num_of_buckets,
                :buckets, :current_object

  def initialize(load_factor = 0.75, capacity = 16)
    @load_factor = load_factor
    @capacity = capacity
    @num_of_buckets = 16
    @buckets = Array.new(16)
    @current_object = nil
  end

  def hash(key)
    hash_code = 0
    prime_number = 31

    key.each_char do |char| 
      hash_code = prime_number * hash_code + char.ord 
#      puts "key: #{key}.each_char { |#{char}| #{hash_code} = #{prime_number} *"
#         + "#{hash_code} + #{char.ord} }"
    end
    hash_code = hash_code % 16
    return hash_code
  end

  def set(key, value)
    index = hash(key)
    node = Node.new(key, value)
    unless self.buckets[index].nil?
      self.buckets[index].append(node)
    else
      list = LinkedList.new
      self.buckets[index] = list
      self.buckets[index].append(node)
    end
    self.buckets[index].length += 1
  end

  def get(key)
    index = hash(key)
    return self.buckets[index].head.value if self.buckets[index].head.key == key
    self.buckets[index].traverse_list do |current_node|
      if current_node.key == key
        return current_node.value
      else
        return "Key not found"
      end
    end
  end

#  def has?(key)
#    puts "key is: #{key}"
#    self.buckets.each do |bucket|
#      if bucket.class == LinkedList
#        puts "bucket not empty"
#      else
#        puts "nothing in bucket"
#      end
#    end
#  end




  def has?(key)
    self.buckets.each do |bucket| 
      next unless bucket.class == LinkedList
      bucket.traverse_list do |current_node, index, counter, 
                                      starts_with_head = true|
        return true if bucket.head.key == key && starts_with_head == true
        return true if current_node.key == key
      end
    end
    return false
  end
end

hash_map = HashMap.new

hash_map.set('kristen', 'orange')
hash_map.set('matt', 'blue')
hash_map.set('natu', 'red')
hash_map.set('bobby', 'black')


puts hash_map.get('kristen')
puts hash_map.get('bobby')

puts hash_map.has?('kristen')
puts hash_map.has?('matt')
puts hash_map.has?('natu')
puts hash_map.has?('bobby')
puts hash_map.has?('richard')
