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
      data = yield current_node, index, counter, start_with_head if block_given?
      counter += 1
      start_with_head = false
      binding.pry
    end
    data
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

  def has?(key)
    self.buckets.each do |bucket| 
      puts "restarting inner loop"
      next if bucket.nil?
      bucket.traverse_list do |current_node, i, c, starts_with_head = true|
        puts current_node.key + "<- current_node.key"
        puts key + "<- key"
        return true if bucket.head.key == key && starts_with_head == true
        return true if current_node.key == key
      end
      puts "outside of traverse_list"
    end
    return false
  end
    
      
end

hash_map = HashMap.new
puts hash_map.hash('matt')
puts hash_map.hash('natu')
puts hash_map.hash('kristen')
hash_map.set('matt', 'red')
hash_map.set('natu', 'blue')
hash_map.set('kristen', 'cool')

puts hash_map.buckets[4].length

puts hash_map.get('matt')
puts hash_map.get('natu')
puts hash_map.has?('matt')
puts hash_map.has?('kristen')

#hash_map.buckets[11].traverse_list do |current_node, i, c, starts_with_head| 
#  puts hash_map.buckets[11].head.value if starts_with_head == true
#  puts current_node.value 
#end

#list = LinkedList.new
#node1 = Node.new('name', 'matt')
#node2 = Node.new('color', 'red')
#node3 = Node.new('what', 'yes')

#list.append(node1)
#list.append(node2)
#list.append(node3)




